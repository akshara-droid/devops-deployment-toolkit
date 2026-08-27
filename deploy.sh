#!/bin/bash

LOG_FILE="logs/deployment.log"

echo "=================================================="
echo "          DEVOPS DEPLOYMENT TOOLKIT"
echo "=================================================="

echo ""
echo "DATE        : $(date)"
echo "PROJECT     : DevOps Web Application"
echo "IMAGE       : webimage"
echo "CONTAINER   : webcontainer"
echo "PORT        : 8080 -> 80"

echo ""
echo "=================================================="
echo "                 DEPLOYMENT"
echo "=================================================="

echo ""
echo "[1] Building Docker Image"

if sudo docker build -t webimage . > /tmp/docker_build.log 2>&1
then
    echo "    ✓ Image built successfully"
else
    echo "    ✗ Image build failed"
    cat /tmp/docker_build.log
    exit 1
fi

echo ""
echo "[2] Stopping Previous Container"

sudo docker stop webcontainer > /dev/null 2>&1

if [ $? -eq 0 ]
then
    echo "    ✓ Previous container stopped"
else
    echo "    - No previous container running"
fi

echo ""
echo "[3] Removing Previous Container"

sudo docker rm webcontainer > /dev/null 2>&1

if [ $? -eq 0 ]
then
    echo "    ✓ Previous container removed"
else
    echo "    - No previous container to remove"
fi

echo ""
echo "[4] Starting New Container"

if sudo docker run -d -p 8080:80 --name webcontainer webimage > /tmp/docker_run.log 2>&1
then
    echo "    ✓ Container started"
else
    echo "    ✗ Container failed to start"
    cat /tmp/docker_run.log
    exit 1
fi

echo ""
echo "=================================================="
echo "                 HEALTH CHECK"
echo "=================================================="

echo ""
echo "Application URL : http://localhost:8080"

sleep 2

if curl -s http://localhost:8080 > /dev/null
then
    echo "Container Status: RUNNING"
    echo "Application     : HEALTHY"
else
    echo "Container Status: FAILED"
    echo "Application     : NOT RESPONDING"
    exit 1
fi

echo ""
echo "=================================================="
echo "                 DEPLOYMENT STATUS"
echo "=================================================="

echo ""
echo "✓ DEPLOYMENT SUCCESSFUL"

echo ""
echo "=================================================="
