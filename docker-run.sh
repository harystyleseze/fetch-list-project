#!/bin/bash

# Build the Docker image
docker build -t fetch-list-project .

# Run the Docker container
docker run -p 8080:80 fetch-list-project