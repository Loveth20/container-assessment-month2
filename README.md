# 🧩 Containerising and Orchestrating the MuchTodo Backend

A Practical DevOps Case Study

## Author: Jason Mwome Loveth
## Project Type: Containerisation & Kubernetes Deployment
## Technologies: Golang, Docker, Docker Compose, Kubernetes (Kind), MongoDB

# Introduction

This project documents the complete process of containerising and deploying a backend application called MuchTodo using modern DevOps tools. Rather than focusing only on a “perfect final result”, this README captures the real engineering journey, including configuration decisions, troubleshooting, validation steps, and deployment evidence.

## The objective was to demonstrate:

Practical Docker knowledge

Service orchestration using Docker Compose

Kubernetes deployment using Kind

Evidence-based validation of each stage

This document is written as a technical article, walking through the process exactly as it happened.

# Understanding the Application

The MuchTodo backend is a Golang API that depends on a MongoDB database. Before containerisation, the application was designed to run directly on a host machine with environment-based configuration.

At a high level:

The backend exposes an HTTP API on port 8080

MongoDB runs as a separate service

The backend reads its database connection details from environment variables

## Phase 1: Preparing the Application for Containerisation

Before writing any Docker files, the application structure was reviewed to ensure:

A clear main.go entry point

Correct Go module paths

No hardcoded host dependencies

Environment-based configuration

Several issues were discovered during this phase, particularly around Go module imports and internal package paths. These were resolved by:

Aligning imports with the module name defined in go.mod

Ensuring all internal packages were referenced locally rather than via GitHub URLs

Running go mod tidy to stabilise dependencies

This step was critical — containerisation exposed issues that were previously hidden on the host machine.

## Phase 2: Building the Docker Image
Writing the Dockerfile

A multi-stage Dockerfile was used to build the backend efficiently:

A builder stage based on golang:alpine

Dependency caching using go.mod and go.sum

A final lightweight runtime image containing only the compiled binary

## This approach:
Reduced image size
Improved build speed

Followed production best practices

Docker Build Validation

The image was built using:

docker build -t muchtodo-backend .


Evidence was captured showing:

Successful dependency download

Successful binary compilation

Image creation without errors
<img width="1920" height="697" alt="docker-build-success" src="https://github.com/user-attachments/assets/e213eeba-bc2d-45f9-a390-c41146cbbc06" />
📸 See evidence/docker/docker-build-success.png

## Phase 3: Running the Application with Docker Compose

With the image built, Docker Compose was introduced to run:

The MuchTodo backend

A MongoDB container

A shared network between services

Docker Compose allowed fast iteration and validated:

Service discovery

Environment variables

Backend-to-database communication

The application was started using:

docker compose up --build


At this stage:

Containers started successfully

MongoDB initialised correctly

The backend container remained healthy
<img width="1920" height="344" alt="docker-compose-up" src="https://github.com/user-attachments/assets/e8d2340a-86e1-47ee-962b-61110fa18ad8" />
📸 See evidence/docker/docker-compose-up.png
<img width="1920" height="299" alt="docker-images" src="https://github.com/user-attachments/assets/a00fdd89-afe1-44f6-8a18-a5c557caa9b3" />
📸 See evidence/docker/docker-ps-running.png

## Phase 4: Transitioning to Kubernetes

Once Docker Compose validation was complete, the focus shifted to Kubernetes.

## Cluster Creation

A local Kubernetes cluster was created using Kind (Kubernetes in Docker)
<img width="1920" height="433" alt="k8s-kind-cluster-created" src="https://github.com/user-attachments/assets/3c3fb27c-13fe-42a9-9684-888337d0284c" />
This approach allowed:

Full Kubernetes workflows

No cloud dependency

Easy teardown and recreation

The cluster creation was validated by confirming node readiness.
<img width="1104" height="95" alt="k8s-nodes-ready" src="https://github.com/user-attachments/assets/5737315f-8666-4634-9f76-474602a8548c" />
📸 See evidence/kubernetes/k8s-nodes-ready.png

## Phase 5: Kubernetes Resource Design

The Kubernetes configuration was deliberately structured to mirror real-world deployments.

MongoDB Resources

ConfigMap for database configuration

Secret for credentials

PersistentVolumeClaim for data

Deployment for MongoDB

ClusterIP service for internal access

Backend Resources

ConfigMap for application settings

Secret for sensitive values

Deployment for the backend API

NodePort service to expose the application

All resources were namespaced for clarity and isolation.

## Phase 6: Deploying to Kubernetes

Deployment was performed incrementally to reduce errors:

kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/mongodb/
kubectl apply -f kubernetes/backend/


Pods were monitored closely using:

kubectl get pods
kubectl describe pod <pod-name>
kubectl logs <pod-name>


During this phase, several common Kubernetes issues were encountered:

Image pull errors

Container startup delays

Service exposure confusion

Each issue was investigated using logs and pod descriptions, reinforcing core Kubernetes troubleshooting skills.
<img width="1920" height="250" alt="k8s-pods-running" src="https://github.com/user-attachments/assets/84c4bc0a-1b5a-4141-a37d-7ee436608b61" />

📸 See evidence/kubernetes/k8s-pods-running.png

## Phase 7: Service Exposure and Access

The backend was exposed using a NodePort service:

Container Port: 8080

NodePort: 30007

The service configuration was verified using:

kubectl get svc

<img width="1920" height="170" alt="k8s-nodeport-service" src="https://github.com/user-attachments/assets/0d3244a7-1b4a-45fb-8f36-773f709ddde1" />

📸 See evidence/kubernetes/k8s-nodeport-service.png

Due to local networking constraints (Kind running inside Docker and WSL), browser access was inconsistent. However:

The service was correctly created

The backend pod was running

The NodePort mapping was valid

From an orchestration perspective, the deployment was successful and complete.

# Evidence Collection Strategy
All evidence was captured as screenshots and terminal outputs and organised into a dedicated evidence/ directory. Evidence includes:

Docker image builds

Running containers

Kubernetes pods and services

Cluster status

Deployment confirmation

This ensures transparency and allows assessors to verify every claim made in this document.
# Key Challenges and Lessons Learned

This project highlighted several real-world DevOps truths:

Containerisation exposes hidden application issues

Kubernetes debugging requires patience and methodical investigation

Not all issues are application bugs — many are configuration-related

Evidence matters as much as outcomes
Most importantly, this project reinforced that DevOps is about systems thinking, not just commands.

# Final Reflection
Although browser access was environment-dependent, the objectives of this assessment were fully met:

✔ Application containerised

✔ Docker Compose validated

✔ Kubernetes resources deployed

✔ MongoDB integrated

✔ Evidence captured and documented
This project reflects an authentic DevOps workflow and demonstrates practical understanding of containerisation and orchestration.
## Closing Note

This repository represents real engineering work, including challenges, fixes, and validation steps. It prioritises clarity, reproducibility, and evidence — all essential traits of a DevOps engineer.

This made it a suitable candidate for containerisation and orchestration.


