# Project Scope

## Overview

This project implements a **manual containerized microservices system** using Docker.
It is designed to demonstrate how distributed applications can be built, deployed, and managed **without orchestration tools** such as Docker Compose or Kubernetes.

The system consists of multiple independent services that communicate over a shared Docker network, mimicking real-world cloud-native architectures.

---

## Objectives

The main objectives of this project are:

* Understand how to build and package applications using Dockerfiles
* Deploy multiple services as isolated containers
* Enable inter-service communication using Docker networking
* Explore service discovery using Docker DNS
* Demonstrate basic service replication
* Analyze system behavior without orchestration tools

---

## Scope of Implementation

This project focuses on the following components:

### 1. Application Layer

* Flask-based microservices:

  * Order Service
  * Inventory Service
  * Notification Service

Each service is independently containerized and runs in its own environment.

---

### 2. Containerization Layer

* Docker images built manually using Dockerfiles
* Each service has its own runtime and dependencies
* Images are tagged and optionally pushed to Docker Hub

---

### 3. Networking Layer

* Custom Docker network (`order-net`)
* Service-to-service communication via container names
* Internal DNS-based service discovery

---

### 4. Execution Workflow

* Manual lifecycle management:

  * Build → Run → Test → Cleanup
* No use of orchestration tools
* Scripts are used only to simplify repetitive commands

---

### 5. Replication Scenario (Advanced)

* Inventory service replicated into multiple containers
* Shared network alias used for service abstraction
* Demonstrates request distribution behavior

---

## Out of Scope

The following features are intentionally excluded:

* Docker Compose or Kubernetes orchestration
* Load balancing using reverse proxies (e.g., NGINX)
* Shared databases or persistent storage
* Centralized logging or monitoring
* Automatic scaling or failover mechanisms

These limitations are intentional to highlight the boundaries of manual container management.

---

## Key Learning Outcomes

This project enables understanding of:

* How microservices interact over container networks
* The difference between containerization and orchestration
* The challenges of state management in distributed systems
* The limitations of simple replication without coordination
* The importance of higher-level tools for production environments

---

## Conclusion

This project serves as a **foundational step toward understanding distributed systems**.
It bridges the gap between basic Docker usage and real-world infrastructure by exposing both capabilities and limitations of manual container-based deployments.

---

