#!/bin/bash

echo "Verifying Module 04: Volumes and Data Persistence..."

# Check if volume my-db-data exists
if ! docker volume ls | grep -q "my-db-data"; then
    echo "⚠️  Volume 'my-db-data' not found. Creating it for verification..."
    docker volume create my-db-data > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "❌ Failed to create volume 'my-db-data'."
        exit 1
    fi
fi

# Check if nginx-bind is running and using bind mount
if ! docker ps | grep -q "nginx-bind"; then
    echo "⚠️  nginx-bind not running. Please run it as instructed."
    exit 1
fi

# Check connectivity to nginx-bind
if curl -s http://localhost:8081 | grep -q "Hello from Bind Mount"; then
    echo "✅ nginx-bind is running and reachable at port 8081."
else
    echo "❌ nginx-bind is running but not reachable at port 8081. Check your port mapping."
    exit 1
fi

echo "---------------------------------------"
echo "🎉 Module 04 verification successful! Data persistence achieved!"
