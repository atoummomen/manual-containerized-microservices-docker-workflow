# Scripts Overview

This directory contains utility scripts for managing the lifecycle of the microservices system.

The scripts are designed to support a **manual container orchestration workflow**, allowing full control over building, running, testing, and cleaning the environment without using tools like Docker Compose.

---

## Available Scripts

### 1. build-images.sh

Builds Docker images for all services.

```bash
./build-images.sh
```

**What it does:**

* Builds images for:

  * Order Service
  * Inventory Service
  * Notification Service
* Tags images under the Docker Hub namespace

---

### 2. run-core-stack.sh

Starts the application in **core mode (single inventory instance)**.

```bash
./run-core-stack.sh
```

**What it does:**

* Creates a Docker network (`order-net`)
* Runs:

  * `inventory` (port 5000)
  * `notification` (port 6000)
  * `order` (port 8080)

This represents the baseline deployment.

---

### 3. run-replicated-inventory.sh

Starts the application with **replicated inventory service**.

```bash
./run-replicated-inventory.sh
```

**What it does:**

* Creates a Docker network (`order-net`)
* Runs:

  * `inventory1`
  * `inventory2`
  * both using `--network-alias inventory`
* Runs:

  * `notification`
  * `order`

This scenario demonstrates service replication and DNS-based service abstraction.

---

### 4. test-endpoints.sh

Tests the system using HTTP requests (core mode).

```bash
./test-endpoints.sh
```

**What it does:**

* Checks initial stock
* Sends multiple order requests
* Verifies stock depletion behavior
* Displays notification logs

**Note:**
This script is designed for **core mode only**, where the inventory service is exposed on port `5000`.

---

### 5. cleanup.sh

Removes all containers and the Docker network.

```bash
./cleanup.sh
```

**What it does:**

* Stops and removes all containers:

  * `order`
  * `inventory`
  * `inventory1`
  * `inventory2`
  * `notification`
* Removes the `order-net` network

---

## Recommended Workflow

### 1. Build images

```bash
./build-images.sh
```

---

### 2. Clean environment

```bash
./cleanup.sh
```

---

### 3. Run system

#### Core mode

```bash
./run-core-stack.sh
```

#### Replicated mode

```bash
./run-replicated-inventory.sh
```

---

### 4. Test system

```bash
./test-endpoints.sh
```

---

### 5. Cleanup after testing

```bash
./cleanup.sh
```

---

## Design Notes

* Scripts are intentionally separated by responsibility
* Cleanup is handled independently to avoid duplication
* Each script represents a specific stage of the system lifecycle
* Manual execution reflects real-world container management without orchestration tools

---

## Summary

These scripts provide a structured and transparent workflow for:

* Building container images
* Running microservices manually
* Testing system behavior
* Managing environment cleanup

They reinforce the project’s goal of demonstrating **manual container orchestration and service interaction using Docker**.

---

