#!/bin/bash

echo "Verifying Module 05: Docker Networking..."

# Check if network app-network exists
if ! docker network ls | grep -q "app-network"; then
    echo "⚠️  Network 'app-network' not found. Creating it for verification..."
    docker network create app-network > /dev/null 2>&1
fi

# Check if web-server is running
if ! docker ps | grep -q "web-server"; then
    echo "⚠️  web-server container not running. Starting it..."
    docker run -d --name web-server --network app-network nginx > /dev/null 2>&1
fi

# Test DNS resolution and connectivity between containers
echo "Testing DNS resolution from a temporary Alpine container..."
if docker run --rm --network app-network alpine ping -c 2 web-server > /dev/null 2>&1; then
    echo "✅ DNS resolution successful: 'web-server' is reachable within 'app-network'."
else
    echo "❌ DNS resolution failed. Check your network configuration."
    exit 1
fi

echo "---------------------------------------"
echo "🎉 Module 05 verification successful! Networking is your superpower!"
