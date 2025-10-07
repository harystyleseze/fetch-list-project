# Push to Docker Hub - Quick Guide

This guide will help you push your Docker image to Docker Hub under the username `harystyles`.

## Prerequisites

1. You must have a Docker Hub account with username `harystyles`
2. Docker must be installed on your system
3. You must be logged in to Docker Hub

## Option 1: Using the Publishing Script (Recommended)

The simplest way to publish your image is to use the provided script:

```bash
# First, make sure you're logged in to Docker Hub
docker login

# Then run the publishing script
./docker-publish.sh
```

This script will:
- Build the Docker image
- Tag it with your version from package.json and as "latest"
- Push both tags to Docker Hub

## Option 2: Using Docker Compose

You can also use Docker Compose to build and push the image:

```bash
# Build the image with the tag specified in docker-compose.yml
docker-compose build app

# Push the built image to Docker Hub
docker push harystyles/fetch-list-project:latest
```

## Option 3: Manual Docker Commands

If you prefer using standard Docker commands:

```bash
# Build and tag the image
docker build -t harystyles/fetch-list-project:latest .

# Push to Docker Hub
docker push harystyles/fetch-list-project:latest
```

## GitHub Actions Automation (Optional)

For automated builds, this project includes a GitHub Actions workflow that will build and push the image automatically when you:
- Push to the main branch
- Create a new tag (for versioned releases)

To use this feature, you need to:
1. Add a secret named `DOCKERHUB_TOKEN` in your GitHub repository settings
2. The value should be your Docker Hub access token (not your password)

## Verifying Your Published Image

After pushing, you can verify that your image is available on Docker Hub by visiting:
https://hub.docker.com/r/harystyles/fetch-list-project

Or by pulling it from another machine:
```bash
docker pull harystyles/fetch-list-project:latest
```