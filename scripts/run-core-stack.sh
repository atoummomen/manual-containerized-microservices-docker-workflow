#!/bin/bash

set -e

docker rm -f order inventory notification 2>/dev/null || true
docker network rm order-net 2>/dev/null || true

docker network create order-net

docker run -d \
  --name inventory \
  --network order-net \
  -p 5000:5000 \
  atoummomen/inventory-img:1.0

docker run -d \
  --name notification \
  --network order-net \
  -p 6000:6000 \
  atoummomen/notification-img:1.0

docker run -d \
  --name order \
  --network order-net \
  -p 8080:8080 \
  atoummomen/order-img:1.0

docker ps
