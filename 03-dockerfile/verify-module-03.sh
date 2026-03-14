#!/bin/bash

echo "Verifying Module 03: Java Dockerfile..."

# Check if my-java-app image is built
if ! docker images | grep -q "my-java-app"; then
    echo "❌ my-java-app image not found. Please build it as instructed."
    exit 1
fi

# Check if java-container is running
if ! docker ps | grep -q "java-container"; then
    echo "⚠️  java-container not running. Attempting to start it..."
    docker run -d --name java-container my-java-app:1.0 > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "❌ Failed to start java-container."
        exit 1
    fi
fi

# Check logs for expected output
if docker logs java-container 2>&1 | grep -q "Hello from Java inside Docker!"; then
    echo "✅ Java application is running correctly inside the container."
else
    echo "❌ Java application logs do not contain expected output. Check your code or Dockerfile."
    exit 1
fi

echo "---------------------------------------"
echo "🎉 Module 03 verification successful! You are now a Java Docker Expert!"
