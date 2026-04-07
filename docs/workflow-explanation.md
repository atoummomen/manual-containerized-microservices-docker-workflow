# Workflow Explanation

## Overview

This document describes the complete execution workflow of the system, from building Docker images to running and testing the microservices.

The workflow is intentionally **manual**, without using orchestration tools, to provide full visibility into each step of the container lifecycle.

---

## Workflow Stages

The system follows a structured sequence:

```text id="s6q9lp"
Build → Cleanup → Run → Test → Cleanup
```

Each stage is executed using dedicated scripts.

---

## 1. Build Stage

```bash id="d2rxjg"
./build-images.sh
```

### Description

* Builds Docker images for all services:

  * Order
  * Inventory
  * Notification
* Uses Dockerfiles located in each service directory
* Tags images under the Docker Hub namespace

### Outcome

Three images are created and stored locally:

```text id="9k7f2b"
atoummomen/order-img:1.0
atoummomen/inventory-img:1.0
atoummomen/notification-img:1.0
```

---

## 2. Cleanup Stage

```bash id="0y0g2h"
./cleanup.sh
```

### Description

* Removes all running containers
* Deletes the custom Docker network (`order-net`)

### Purpose

Ensures a clean environment before starting the system.

---

## 3. Run Stage

Two execution modes are available:

---

### Core Mode

```bash id="tb8n7v"
./run-core-stack.sh
```

### Description

* Creates Docker network (`order-net`)
* Starts:

  * Inventory (single instance)
  * Notification
  * Order

### Result

A fully functional microservices system with a single inventory instance.

---

### Replicated Mode

```bash id="3s5zkm"
./run-replicated-inventory.sh
```

### Description

* Creates Docker network (`order-net`)
* Starts:

  * Inventory replicated as:

    * `inventory1`
    * `inventory2`
  * Both share the alias `inventory`
* Starts:

  * Notification
  * Order

### Result

A system where multiple backend instances serve the same service name.

---

## 4. Test Stage

```bash id="w4i3xq"
./test-endpoints.sh
```

### Description

* Sends HTTP requests to the system
* Verifies:

  * Order processing
  * Inventory depletion
  * Notification behavior

### Important Note

This script is designed for **core mode**, where inventory is exposed on port `5000`.

---

## 5. Final Cleanup

```bash id="xyb6oh"
./cleanup.sh
```

### Description

* Stops all containers
* Removes the network

Ensures no leftover resources remain after execution.

---

## System Flow Summary

```text id="1j0o4x"
Client → Order Service → Inventory Service → Notification Service
```

---

## Key Observations

* Services communicate via HTTP over Docker network
* No orchestration tool is used; all steps are manual
* Replication introduces multiple service instances
* Request distribution is not guaranteed or controlled
* State is not shared between replicated containers

---

## Design Rationale

The workflow is intentionally manual to:

* Expose each step of container lifecycle management
* Demonstrate how services are built and connected
* Highlight limitations without orchestration
* Provide a clear learning path toward advanced tools

---

## Conclusion

This workflow reflects a simplified version of real-world container deployment pipelines.

By executing each step manually, the project reveals both the power and limitations of Docker-based systems without orchestration, providing a strong foundation for understanding distributed architectures.
