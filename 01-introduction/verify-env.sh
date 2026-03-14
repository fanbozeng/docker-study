#!/bin/bash

echo "Starting Docker Environment Verification..."

# Check Docker version
if ! docker --version > /dev/null 2>&1; then
    echo "❌ Docker is not installed or not in PATH."
    exit 1
else
    echo "✅ Docker version: $(docker --version)"
fi

# Check Docker info
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker daemon is not running."
    exit 1
else
    echo "✅ Docker daemon is running."
fi

# Check if hello-world image exists
if ! docker images | grep -q "hello-world"; then
    echo "⚠️  hello-world image not found locally. Running 'docker run hello-world'..."
    docker run hello-world > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "✅ hello-world image successfully pulled and run."
    else
        echo "❌ Failed to pull or run hello-world."
        exit 1
    fi
else
    echo "✅ hello-world image is present."
fi

echo "---------------------------------------"
echo "🎉 All checks passed! You are ready to move on to Module 02."
