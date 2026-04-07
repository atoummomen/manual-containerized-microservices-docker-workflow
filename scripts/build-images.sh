#!/bin/bash

set -e

docker build -t atoummomen/order-img:1.0 ./order
docker build -t atoummomen/inventory-img:1.0 ./inventory
docker build -t atoummomen/notification-img:1.0 ./notification

docker image ls
