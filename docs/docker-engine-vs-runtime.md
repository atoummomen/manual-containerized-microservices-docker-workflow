# Docker Engine vs Container Runtime

## Overview

This document explains the difference between the **Docker Engine** and the **container runtime**, and how both are involved in running containers in this project.

Although this project interacts only with Docker at a high level, understanding the underlying runtime is essential for a complete view of container-based systems.

---

## High-Level Architecture

When executing a command such as:

```bash id="k7c5e1"
docker run -d --name order ...
```

The following layers are involved:

```text id="q8t2p9"
Docker CLI
    ↓
Docker Engine
    ↓
containerd
    ↓
runc (container runtime)
    ↓
Linux Kernel (namespaces, cgroups)
```

---

## Docker Engine

### Definition

The Docker Engine is the **management layer** responsible for:

* Building images
* Managing containers
* Handling networking
* Managing volumes
* Providing a user-facing API

It acts as the **controller** of the container lifecycle.

---

### Responsibilities in This Project

In this project, Docker Engine is used to:

* Build images from Dockerfiles
* Create and manage containers
* Create and manage the Docker network (`order-net`)
* Connect containers to the network
* Expose ports to the host

All commands such as:

```bash id="v3m1d7"
docker build
docker run
docker network create
```

are handled by the Docker Engine.

---

## Container Runtime

### Definition

A container runtime is the **low-level component** responsible for actually creating and running containers.

In modern Docker systems, this is typically:

* `runc` (OCI-compliant runtime)

---

### Responsibilities

The container runtime:

* Creates container processes
* Sets up Linux namespaces (isolation)
* Applies cgroups (resource control)
* Mounts filesystem layers
* Executes the container process

---

## What Happens When You Run a Container

When running:

```bash id="f1z4yx"
docker run atoummomen/order-img:1.0
```

The following sequence occurs:

1. Docker Engine receives the request
2. Docker Engine communicates with `containerd`
3. `containerd` prepares the container environment
4. `runc` is invoked to create the container
5. The Linux kernel enforces isolation and resource limits

---

## Relationship Between Engine and Runtime

| Component     | Role                        |
| ------------- | --------------------------- |
| Docker Engine | High-level management       |
| containerd    | Container lifecycle manager |
| runc          | Low-level container runtime |

The Engine does not directly create containers; it delegates execution to the runtime.

---

## Connection to This Project

Although this project does not directly interact with the container runtime, every container created relies on it internally.

Each command such as:

```bash id="0ljzsk"
docker run ...
```

implicitly uses:

* `containerd`
* `runc`
* Linux kernel features

This means that the system behavior observed in this project is ultimately enforced by the runtime layer.

---

## Conceptual Insight

This project demonstrates Docker usage at a **high abstraction level**.

In contrast, lower-level projects (e.g., using `unshare`, namespaces, or manual root filesystems) operate at the level of the container runtime.

Understanding both levels provides a complete picture:

* Docker Engine → usability and orchestration
* Container Runtime → actual execution and isolation

---

## Conclusion

Docker simplifies container management, but it is the container runtime that performs the actual work of running containers.

This separation of responsibilities is fundamental to modern container platforms and explains how tools like Kubernetes can operate independently of Docker while still relying on container runtimes.

---

