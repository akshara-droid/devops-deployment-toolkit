#!/bin/bash

CONTAINER="webcontainer"

echo "===== CONTAINER MONITOR ====="

if sudo docker ps --format "{{.Names}}" | grep -q "^$CONTAINER$"
then
    echo "✓ $CONTAINER is running"
else
    echo "✗ $CONTAINER is not running"
    echo "Attempting to restart..."

    sudo docker start $CONTAINER

    if sudo docker ps --format "{{.Names}}" | grep -q "^$CONTAINER$"
    then
        echo "✓ Container recovered successfully"
    else
        echo "✗ Container recovery failed"
        exit 1
    fi
fi
