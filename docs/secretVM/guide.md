A **complete step-by-step guide** to:

> ✅ Dockerize a frontend app (like your React + Vite project)
> ✅ Set it up for **local development** (hot reload)
> ✅ Prepare a secure, production-ready image
> ✅ Automatically build and push the image to Docker Hub using GitHub Actions
> ✅ Deploy it safely to a **confidential cloud environment** (like SecretVM)

This guide assumes you already have a working frontend project like:

```json
{
  "name": "fetch-list-project",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "react": "^19.1.1",
    "react-dom": "^19.1.1"
  },
  ...
}
```

---

# 🧭 Table of Contents

1. [📁 Project Setup](#-project-setup)
2. [🐳 Local Docker Setup (Dev)](#-local-docker-setup-dev)
3. [🛠️ Production Dockerfile (Multi-stage)](#️-production-dockerfile-multi-stage)
4. [🔁 Docker Compose: Local vs Prod](#-docker-compose-local-vs-prod)
5. [🚀 GitHub Workflow to Build & Push](#-github-workflow-to-build--push)
6. [🔐 Deploying to SecretVM](#-deploying-to-secretvm)
7. [✅ Best Practices Summary](#-best-practices-summary)

---

## 📁 Project Setup

### ✅ Folder structure:

```bash
fetch-list-project/
├── Dockerfile              # Production
├── Dockerfile.dev          # Local development
├── docker-compose.yaml     # Prod (SecretVM)
├── docker-compose.dev.yaml # Local dev
├── nginx.conf              # (Optional) Custom Nginx config
├── public/
├── src/
├── package.json
└── ...
```

### ✅ .dockerignore

Create a `.dockerignore` to reduce build size:

```dockerignore
node_modules
dist
.git
.vscode
.env
```

---

## 🐳 Local Docker Setup (Dev)

### 📄 `Dockerfile.dev`

```Dockerfile
# Dockerfile.dev
FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
```

This:

* Uses a Node image
* Installs dependencies
* Runs Vite dev server for hot reload
* Exposes port `5173`

---

### 📄 `docker-compose.dev.yaml`

```yaml
version: "3.8"

services:
  frontend:
    build:
      context: .
      dockerfile: Dockerfile.dev
    ports:
      - "5173:5173"
    volumes:
      - .:/app
      - /app/node_modules
    environment:
      - NODE_ENV=development
```

Then run:

```bash
docker compose -f docker-compose.dev.yaml up --build
```

### Why this works

* `volumes:` keeps your code in sync with the container
* `npm run dev` allows for **hot reload**
* `NODE_ENV=development` enables dev tools

---

## 🛠️ Production Dockerfile (Multi-stage)

### 📄 `Dockerfile`

```Dockerfile
# Stage 1: Build
FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build


# Stage 2: Serve
FROM nginx:alpine

COPY --from=builder /app/dist /usr/share/nginx/html

# Optional custom config
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

### Why Multi-stage?

* Keeps the final image **lean** (only contains static files + Nginx)
* Improves **security** (no build tools or source code)
* Supports **verifiable and repeatable builds**

---

## 🔁 Docker Compose: Local vs Prod

### 📄 `docker-compose.yaml` (for SecretVM)

```yaml
version: "3.8"

services:
  app:
    image: harystyles/fetch-list-project@sha256:<digest>
    ports:
      - "8080:80"
    restart: unless-stopped
    environment:
      - NODE_ENV=production
```

### Why two Compose files?

| File                      | Purpose             |
| ------------------------- | ------------------- |
| `docker-compose.dev.yaml` | Local development   |
| `docker-compose.yaml`     | Production/SecretVM |

---

## 🚀 GitHub Workflow to Build & Push

### 📄 `.github/workflows/build-and-push.yml`

```yaml
name: Build and Push Docker Image

on:
  push:
    branches:
      - main

jobs:
  build:
    runs-on: ubuntu-latest

    env:
      IMAGE_NAME: harystyles/fetch-list-project

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Log in to Docker Hub
        uses: docker/login-action@v3
        with:
          username: ${{ secrets.DOCKER_USERNAME }}
          password: ${{ secrets.DOCKER_PASSWORD }}

      - name: Set up Buildx
        uses: docker/setup-buildx-action@v3

      - name: Build and push image
        uses: docker/build-push-action@v5
        with:
          context: .
          file: Dockerfile
          push: true
          tags: |
            ${{ env.IMAGE_NAME }}:latest
            ${{ env.IMAGE_NAME }}:${{ github.sha }}

      - name: Output digest
        id: image_digest
        run: |
          echo "digest=$(docker buildx imagetools inspect ${{ env.IMAGE_NAME }}:${{ github.sha }} --format '{{.Digest}}')" >> "$GITHUB_OUTPUT"

      - name: Show image info
        run: |
          echo "Image: ${{ env.IMAGE_NAME }}:${{ github.sha }}"
          echo "Digest: ${{ steps.image_digest.outputs.digest }}"
```

### 🛡️ GitHub Secrets Required

Go to **Repo → Settings → Secrets** and add:

| Key               | Value                        |
| ----------------- | ---------------------------- |
| `DOCKER_USERNAME` | Your Docker Hub username     |
| `DOCKER_PASSWORD` | Your Docker Hub access token |

---

## 🔐 Deploying to SecretVM

### 1. Replace image digest in `docker-compose.yaml`:

Once CI builds and pushes the image, grab the digest from the GitHub Actions logs:

```yaml
services:
  app:
    image: harystyles/fetch-list-project@sha256:<digest_here>
```

---

### 2. Upload to SecretVM

Use the SecretVM CLI or dashboard to upload the Compose file. **Important**:

* No `build:` block in Compose
* No dev services
* Must use **immutable image references**

---

### 3. Optional: Sign your image

Use [Cosign](https://github.com/sigstore/cosign) to sign your image:

```bash
cosign sign harystyles/fetch-list-project@sha256:<digest>
```

This gives **cryptographic proof** of who built the image — ideal for confidential environments.

---

## ✅ Best Practices Summary

| Area           | Dev Environment              | Prod / SecretVM                    |
| -------------- | ---------------------------- | ---------------------------------- |
| Dockerfile     | `Dockerfile.dev` (full Node) | `Dockerfile` (multi-stage + Nginx) |
| Compose file   | `docker-compose.dev.yaml`    | `docker-compose.yaml`              |
| Build location | Local                        | CI/CD (GitHub Actions)             |
| Volumes        | Used                         | ❌ Not used                         |
| Source code    | Mounted                      | ❌ Not included in final image      |
| npm install    | Inside container             | Only in build stage                |
| Port           | 5173                         | 8080 (Nginx serving static files)  |
| Image tag      | None                         | SHA256 digest (immutable)          |
| Registry       | N/A                          | Docker Hub or private registry     |
| Deployment     | `docker compose up` locally  | Upload Compose to SecretVM         |

---

## 🚀 You're Now Ready!

You’ve set up:

✅ A modern React/Vite frontend
✅ Local dev with live reload
✅ Production-grade, secure image for SecretVM
✅ CI/CD with GitHub Actions
✅ Immutable, reproducible builds

---

### Want More?

* Add CI step to **auto-update the Compose file** with new image digests
* Create a full **SecretVM deployment pipeline**
