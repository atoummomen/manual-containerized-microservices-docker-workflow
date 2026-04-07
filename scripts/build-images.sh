#!/bin/bash

set -e

echo "Building Docker images..."

docker build -t atoummomen/order-img:1.0 ./order
docker build -t atoummomen/inventory-img:1.0 ./inventory
docker build -t atoummomen/notification-img:1.0 ./notification

echo "Build completed. Available images:"
docker images