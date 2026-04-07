# Load Balancing Notes

## Overview

This document explains the behavior observed when the Inventory Service is replicated and accessed through a shared service name.

Although multiple instances of the service are running, the system does **not implement true load balancing**.
Instead, it demonstrates how request distribution works in a basic Docker networking setup.

---

## Replication Setup

The Inventory Service is deployed as two separate containers:

```text id="j5k2zf"
inventory1
inventory2
```

Both containers are connected to the same Docker network and share the same alias:

```bash id="3a2l7v"
--network-alias inventory
```

---

## Service Access

The Order Service communicates with the inventory using:

```text id="8h7d1m"
http://inventory:5000
```

Docker resolves the hostname `inventory` using its internal DNS.

---

## DNS-Based Resolution

Docker’s embedded DNS may return multiple IP addresses associated with the alias:

```text id="k9s8v3"
inventory → [IP_inventory1, IP_inventory2]
```

This resembles a **round-robin resolution mechanism**, where multiple endpoints are available for the same service name.

---

## Observed Behavior

In practice:

* Some requests are handled by `inventory1`
* Some requests are handled by `inventory2`
* In some cases, all requests may go to a single instance

This behavior is **not deterministic**.

---

## Important Limitation

### No Real Load Balancing

Docker does not provide:

* Traffic distribution control
* Request scheduling
* Health-based routing

There is no component actively balancing load between containers.

---

## Client-Side Influence

The actual request distribution depends on the client (Order Service):

* The HTTP client (`requests` library) may reuse connections
* DNS resolution may happen only once
* Requests may repeatedly target the same container

This means:

```text id="n4q2yt"
Multiple replicas ≠ guaranteed load balancing
```

---

## State Management Issue

Each Inventory instance maintains its own in-memory state:

```text id="l8v5k1"
inventory1 → stock = 3
inventory2 → stock = 3
```

There is no shared storage between replicas.

---

### Consequences

* Stock values diverge between instances
* System behavior becomes inconsistent
* Order results may vary depending on which instance is used

---

## Key Insight

This setup highlights a fundamental principle:

> Replication alone is not sufficient for building reliable distributed systems.

To achieve correct behavior, additional components are required:

* Load balancer (e.g., NGINX, HAProxy)
* Shared database or cache (e.g., Redis)
* Service orchestration platform (e.g., Kubernetes)

---

## Real-World Comparison

| Feature              | This Project | Production Systems |
| -------------------- | ------------ | ------------------ |
| Multiple instances   | ✔ Yes        | ✔ Yes              |
| DNS-based resolution | ✔ Yes        | ✔ Yes              |
| Load balancing       | ❌ No         | ✔ Yes              |
| Shared state         | ❌ No         | ✔ Yes              |
| Health checks        | ❌ No         | ✔ Yes              |

---

## Conclusion

This project demonstrates how service replication works at a basic level using Docker networking.
However, it also clearly shows the limitations of such an approach.

True load balancing requires additional infrastructure beyond simple container replication.

---

