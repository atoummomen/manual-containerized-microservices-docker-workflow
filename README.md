# Manual Containerized Microservices Docker Workflow

## Overview

This project demonstrates a **manual containerized microservices architecture** using Docker.

It focuses on understanding how distributed systems are built and managed **without orchestration tools** such as Docker Compose or Kubernetes.
All services are deployed, connected, and tested manually to expose the full container lifecycle and system behavior.

---

## Architecture

The system consists of three independent microservices:

* **Order Service** → entry point and workflow coordinator
* **Inventory Service** → manages stock and reservations
* **Notification Service** → handles post-processing events

Each service runs in its own container and communicates over a shared Docker network.

---

## Key Features

* Manual Docker image building using Dockerfiles
* Multi-container deployment without orchestration
* Inter-service communication via Docker networking
* Service discovery using Docker DNS
* Replication of backend service (Inventory)
* Demonstration of system limitations without load balancing

---

## System Flow

```text
Client → Order Service → Inventory Service → Notification Service
```

---

## Project Structure

```
manual-containerized-microservices-docker-workflow/
│
├── services/        # Microservices (Flask apps + Dockerfiles)
├── scripts/         # Build, run, test, cleanup scripts
├── docs/            # Technical explanations and system concepts
├── architecture/    # System diagrams (draw.io + PNG)
└── screenshots/     # Execution and validation evidence
```

---

## Quick Start

### 1. Build images

```bash
./scripts/build-images.sh
```

---

### 2. Clean environment

```bash
./scripts/cleanup.sh
```

---

### 3. Run system

#### Core mode

```bash
./scripts/run-core-stack.sh
```

#### Replicated inventory mode

```bash
./scripts/run-replicated-inventory.sh
```

---

### 4. Test system

```bash
./scripts/test-endpoints.sh
```

---

### 5. Cleanup

```bash
./scripts/cleanup.sh
```

---

## Replication Scenario

The Inventory Service can be replicated into multiple containers:

* `inventory1`
* `inventory2`

Both instances share the same service name using:

```bash
--network-alias inventory
```

### Important

* Requests may be distributed between instances
* Distribution is not guaranteed
* Each instance maintains its own state

---

## Limitations

This project intentionally avoids orchestration tools, leading to:

* No real load balancing
* No shared state between services
* No automatic scaling
* No health checks or failover

These limitations highlight the need for tools like Kubernetes in production environments.

---

## Docker Hub Images

* `atoummomen/order-img:1.0`
* `atoummomen/inventory-img:1.0`
* `atoummomen/notification-img:1.0`

---

## Key Concepts Demonstrated

* Containerization and image building
* Microservices architecture
* Docker networking and DNS
* Manual service orchestration
* Replication vs load balancing
* Stateless vs stateful service challenges

---

## Conclusion

This project provides a clear, hands-on understanding of how containerized microservices operate at a low level.

By avoiding automation tools, it exposes both the **power and limitations of Docker-based systems**, forming a strong foundation for advanced orchestration platforms.

---

