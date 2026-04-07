# Services Overview

This directory contains the core application microservices.

Each service is implemented using **Flask** and packaged as an independent Docker image.
The system follows a **manually orchestrated microservices architecture** (no Docker Compose), designed to simulate real-world container-based deployments.

---

## Architecture Intent

This project demonstrates:

* Service isolation (one container per service)
* Inter-service communication over Docker networking
* Manual container lifecycle management
* Basic service discovery using Docker DNS
* Horizontal replication without orchestration tools

---

## Available Services

### 1. Order Service

**Role:**
Entry point of the system and workflow orchestrator.

**Responsibilities:**

* Accepts incoming HTTP order requests
* Sends reservation requests to Inventory Service
* Triggers Notification Service after success
* Aggregates and returns final response

**Port:** `8080`

---

### 2. Inventory Service

**Role:**
Stock management and reservation handler.

**Responsibilities:**

* Maintains in-memory inventory state
* Processes item reservation requests
* Returns availability status
* Provides reset endpoint for testing

**Port:** `5000`

---

### 3. Notification Service

**Role:**
Post-processing service.

**Responsibilities:**

* Receives notification triggers
* Logs confirmation of completed operations

**Port:** `6000`

---

## Service Communication

All services communicate over a shared Docker network.

Instead of static IPs, Docker provides **internal DNS resolution**:

```
http://inventory:5000
http://notification:6000
```

All inter-service communication is performed using HTTP requests via the Python `requests` library.

This approach enables dynamic service discovery and decouples services from fixed network configurations.

---

## Containerization Model

Each service includes:

* A Python application (`*.py`)
* A Dockerfile defining its runtime environment

Example:

```dockerfile
FROM python:3.8-slim

RUN pip install flask requests

COPY <service-file>.py /app/
WORKDIR /app

CMD ["python", "<service-file>.py"]
```

Each service is built into a separate image and runs in its own container.

---

## Replication (Advanced Scenario)

The Inventory Service can be replicated:

* `inventory1`
* `inventory2`

Both containers share the same DNS alias:

```bash
--network-alias inventory
```

### Behavior

* Docker DNS may return multiple IPs (round-robin style)
* Actual request distribution depends on client behavior (e.g., connection reuse)
* Requests may be routed to different instances

### Limitation

* Inventory data is **not shared between replicas**
* Each container maintains its own independent state
* This leads to inconsistent stock values across instances

This intentionally demonstrates a real-world challenge:

> Stateless services scale easily, while stateful services require shared storage or coordination mechanisms (database, cache, etc.)

---

## Key Design Notes

* Services are loosely coupled via HTTP
* No orchestration tool is used (manual control)
* Network-based communication mimics production systems
* Demonstrates container-level isolation and scaling concepts

---

## Summary

This directory represents the **application layer** of the system:

* Independent microservices
* Docker-based isolation
* Internal service discovery
* Manual infrastructure control

This setup intentionally exposes the gap between containerization and full orchestration, highlighting why tools like Kubernetes are required in production environments.

---

