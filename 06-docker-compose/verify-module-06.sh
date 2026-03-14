#!/bin/bash

echo "Verifying Module 06: Docker Compose..."

# Check if docker-compose is installed
if ! docker-compose --version > /dev/null 2>&1; then
    echo "❌ docker-compose is not installed."
    exit 1
fi

# Check if containers are running via compose
if ! docker-compose ps | grep -q "mysql-db" || ! docker-compose ps | grep -q "java-app"; then
    echo "⚠️  Compose services not running. Attempting to start them..."
    docker-compose up -d > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "❌ Failed to start docker-compose services."
        exit 1
    fi
fi

# Check logs for expected output
if docker-compose logs app 2>&1 | grep -q "Connecting to Database at: db:3306"; then
    echo "✅ Java application successfully configured via Compose environment variables."
else
    echo "❌ Java application did not show expected environment variables. Check your docker-compose.yml."
    exit 1
fi

echo "---------------------------------------"
echo "🎉 Module 06 verification successful! You have mastered Docker Orchestration!"
