🚀 MuchTodo Containerisation & Kubernetes Deployment

Module: Containerisation & Orchestration
Project: MuchTodo Backend Application
Student: Jason Mwome Loveth
Tools Used: Docker · Docker Compose · Kubernetes (Kind) · MongoDB · Golang
📌 Project Overview

This project demonstrates the complete containerisation and orchestration lifecycle of a backend application called MuchTodo.

The goal was to:

Containerise a Golang backend

Run the application locally using Docker Compose

Deploy the application to a Kubernetes cluster

Document deployment evidence clearly and professionally

This repository represents real-world DevOps practices, including troubleshooting, iteration, and deployment validation.
🧱 Application Architecture
Client
  ↓
NodePort Service (8080)
  ↓
MuchTodo Backend (Golang)
  ↓
MongoDB (Kubernetes Deployment)

🐳 Docker Implementation
🔹 Dockerfile
The backend application is built using a multi-stage Dockerfile to ensure:

Small image size

Faster builds

Clean separation between build and runtime

Key highlights:

Golang Alpine image

Dependency caching via go.mod and go.sum

Binary-only final image
🔹 Docker Compose

Docker Compose was used to:

Run the backend and MongoDB locally

Validate environment variables

Test service-to-service communication
