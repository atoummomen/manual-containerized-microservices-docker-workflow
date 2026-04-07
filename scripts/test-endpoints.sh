#!/bin/bash

set -e

echo "Checking initial stock..."
curl http://localhost:5000/stock
echo
echo

echo "Creating order 1..."
curl -X POST http://localhost:8080/order
echo
echo

echo "Creating order 2..."
curl -X POST http://localhost:8080/order
echo
echo

echo "Creating order 3..."
curl -X POST http://localhost:8080/order
echo
echo

echo "Creating order 4 (should fail if stock is exhausted)..."
curl -X POST http://localhost:8080/order
echo
echo

echo "Checking final stock..."
curl http://localhost:5000/stock
echo
echo

echo "Notification logs:"
docker logs notification