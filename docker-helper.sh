#!/bin/bash

echo "===== Docker Hub Publishing Helper ====="
echo "This script will help diagnose issues with Docker Hub publishing"
echo

# Check if docker is installed
if ! command -v docker &> /dev/null; then
  echo "❌ Docker is not installed or not in PATH"
  exit 1
else
  echo "✅ Docker is installed"
fi

# Check docker version
echo
echo "Docker version:"
docker --version

# Check if logged in to Docker Hub
echo
echo "Docker Hub login status:"
docker info 2>/dev/null | grep -E "Username|Registry" || echo "Login information not found in docker info"

# Check if we can pull an image (to verify Docker Hub connectivity)
echo
echo "Testing Docker Hub connectivity:"
if docker pull hello-world:latest &>/dev/null; then
  echo "✅ Successfully pulled test image from Docker Hub"
else
  echo "❌ Failed to pull test image from Docker Hub"
fi

# Print Docker Hub environment variables if any
echo
echo "Docker Hub related environment variables:"
env | grep -i docker

echo
echo "===== Recommendations ====="
echo "1. If you're not logged in, run: docker login"
echo "2. Try running the publishing script with: bash -x ./docker-publish.sh"
echo "   This will print each command as it runs"
echo "3. If all else fails, use manual Docker commands:"
echo "   docker build -t harystyles/fetch-list-project:latest ."
echo "   docker push harystyles/fetch-list-project:latest"