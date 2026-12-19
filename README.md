# To-Do App — Node.js + MongoDB on Kubernetes

Final exam project: a containerized Node.js/Express To-Do web app with MongoDB,
deployed to Kubernetes via a Helm chart with autoscaling and ingress.

## Repository layout

```
code/                     Node.js app source + production Dockerfile
charts/todo/              Helm chart (web app + MongoDB)
.github/workflows/        CI: build & push the image to Docker Hub
```

## 1. Container image

The app is built from `code/Dockerfile` (multi-stage, `node:18-alpine`, runs as
the non-root `node` user, exposes port 3000) and published to Docker Hub:

```
docker.io/talalnaveed/todo-app:latest
```

Build locally:

```bash
docker build -t talalnaveed/todo-app:v1 ./code
```

## 2. Helm chart

Deploys:

- **Web app** — Deployment (2 replicas) + ClusterIP Service (80 → 3000) + HPA (min 2, max 6, 70% CPU)
- **MongoDB** — StatefulSet + PersistentVolumeClaim (1Gi) + headless Service
- **Secret** — MongoDB credentials and the app's `DATABASE_URL`
- **Ingress** — exposes the web app

Install:

```bash
helm install todo charts/todo
```

Package:

```bash
helm package charts/todo
```

## 3. Environment variables

| Component | Variable | Source |
| --- | --- | --- |
| Web | `ENVIRONMENT`, `DATABASE_NAME` | values.yaml |
| Web | `DATABASE_URL` | Secret (`database-url`) |
| MongoDB | `MONGO_INITDB_ROOT_USERNAME` / `MONGO_INITDB_ROOT_PASSWORD` | Secret |

## 4. CI

`.github/workflows/docker-image.yml` builds the image on every push and pushes it
to Docker Hub (using the `DOCKER_HUB_USERNAME` / `DOCKER_HUB_TOKEN` repository
secrets). Pull requests build the image without pushing.
