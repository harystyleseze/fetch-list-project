# Docker
# Dockerized Rick and Morty Character List

This document explains how to build, run, and deploy the fetch-list-project using Docker.

## Docker Hub

The project's Docker image is available on Docker Hub:

```
docker pull harystyles/fetch-list-project
```

[View on Docker Hub](https://hub.docker.com/r/harystyles/fetch-list-project)

## Prerequisites

- Docker installed on your system
- Docker Compose (optional, for development workflow)

## Docker Images

This project uses a multi-stage Docker build:

1. **Build Stage**: Uses Node.js to build the React application
2. **Production Stage**: Uses Nginx to serve the built static files

## Quick Start

### Option 1: Using the script

```bash
./docker-run.sh
```

This will:
- Build the Docker image
- Run the container on port 8080

### Option 2: Using Docker Compose

For production:
```bash
docker-compose up app
```

For development with hot-reload:
```bash
docker-compose up dev
```

## Accessing the Application

- Production build: http://localhost:8080
- Development server: http://localhost:5173

## Docker Compose Services

- **app**: Production-ready Nginx server with optimized build
- **dev**: Development server with hot-reload for active development

## Customization

- Modify `nginx.conf` to change the web server configuration
- Update ports in `docker-compose.yml` if you need different port mappings
- Environment variables can be added to the Docker Compose file as needed

## Building for Production

To build and tag a production image:

```bash
docker build -t fetch-list-project:latest .
```

## Deploying to a Cloud Provider

### Manual Publishing to Docker Hub

To publish the image to Docker Hub manually:

```bash
# Login to Docker Hub
docker login

# Run the publishing script
./docker-publish.sh
```

This will build, tag, and push the image as:
- `harystyles/fetch-list-project:latest`
- `harystyles/fetch-list-project:[version]` (based on package.json version)

### Automated Publishing with GitHub Actions

This repository includes a GitHub Actions workflow that automatically builds and pushes the Docker image to Docker Hub when:
- Code is pushed to the main branch
- A new tag is created (for versioned releases)

The workflow file is located at `.github/workflows/docker.yml`

**Required GitHub Secrets:**
- `DOCKERHUB_TOKEN`: Your Docker Hub access token

Follow your cloud provider's specific instructions for deploying container images.