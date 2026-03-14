#!/bin/bash

echo "Verifying Module 02: Containers and Images..."

# Check if nginx image is present
if ! docker images | grep -q "nginx"; then
    echo "❌ nginx image not found. Please pull it as instructed."
    exit 1
fi

# Check if my-nginx container is running
if ! docker ps | grep -q "my-nginx"; then
    echo "⚠️  my-nginx container not running. Starting it for verification..."
    docker run -d --name my-nginx -p 8080:80 nginx > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "❌ Failed to start my-nginx container."
        exit 1
    fi
fi

# Check connectivity to my-nginx
if curl -s http://localhost:8080 | grep -q "Welcome to nginx"; then
    echo "✅ my-nginx is running and reachable at port 8080."
else
    echo "❌ my-nginx is running but not reachable at port 8080. Check your port mapping."
    exit 1
fi

# Check if redis image is present
if ! docker images | grep -q "redis"; then
    echo "❌ redis image not found. Please pull it as instructed."
    exit 1
fi

echo "---------------------------------------"
echo "🎉 Module 02 verification successful! Well done!"
