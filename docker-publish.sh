#!/bin/bash
set -e

# Configuration
IMAGE_NAME="harystyles/fetch-list-project"
VERSION=$(node -p "require('./package.json').version")
LATEST="latest"

echo "===================================="
echo "🐳 Docker Hub Publisher"
echo "===================================="
echo "Username: harystyles"
echo "Image: $IMAGE_NAME"
echo "Version: $VERSION"
echo "===================================="

# Skip the login check since you're already logged in
echo "🔐 Assuming Docker Hub login is valid..."
echo "✅ Proceeding with image build and push"

# Build the Docker image
echo "🔨 Building Docker image..."
docker build -t "$IMAGE_NAME:$VERSION" -t "$IMAGE_NAME:$LATEST" .
echo "✅ Image built successfully"

# Push to Docker Hub
echo "🚀 Pushing to Docker Hub..."
docker push "$IMAGE_NAME:$VERSION"
docker push "$IMAGE_NAME:$LATEST"
echo "✅ Image pushed successfully"

echo "===================================="
echo "✨ Success! Your image is now available at:"
echo "📦 $IMAGE_NAME:$VERSION"
echo "📦 $IMAGE_NAME:$LATEST"
echo "===================================="