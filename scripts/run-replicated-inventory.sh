#!/bin/bash

set -e

docker rm -f order notification inventory inventory1 inventory2 2>/dev/null || true
docker network rm order-net 2>/dev/null || true

docker network create order-net

docker run -d \
  --name inventory1 \
  --network order-net \
  --network-alias inventory \
  atoummomen/inventory-img:1.0

docker run -d \
  --name inventory2 \
  --network order-net \
  --network-alias inventory \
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
