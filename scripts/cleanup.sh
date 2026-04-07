#!/bin/bash

echo "Cleaning containers and network..."

docker rm -f order inventory notification inventory1 inventory2 2>/dev/null || true
docker network rm order-net 2>/dev/null || true