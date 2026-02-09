# Kubernetes Deployment for Chatbot Application

This directory contains Kubernetes manifests for deploying the Todo AI Chatbot application.

## Prerequisites

- Kubernetes cluster (Minikube, kind, or cloud provider)
- kubectl configured to connect to the cluster
- Helm (for Helm charts)

## Deployment Methods

### Method 1: Direct Kubernetes Manifests

Apply the manifests directly:

```bash
kubectl apply -f secrets.yaml
kubectl apply -f configmap.yaml
kubectl apply -f backend.yaml
kubectl apply -f frontend.yaml
kubectl apply -f mcp-server.yaml
kubectl apply -f ingress.yaml
```

### Method 2: Using Helm Charts

The Helm chart is located in the `helm/chatbot` directory.

1. Navigate to the Helm chart directory:
```bash
cd helm/chatbot
```

2. Install the chart:
```bash
helm install chatbot-release .
```

3. Or upgrade an existing installation:
```bash
helm upgrade chatbot-release .
```

4. To uninstall:
```bash
helm uninstall chatbot-release
```

## Configuration

### Secrets Management

The application requires several secrets:

- `DATABASE_URL`: Connection string for the PostgreSQL database
- `GOOGLE_API_KEY`: API key for Google Gemini integration

For production environments, consider using one of these secure approaches:

#### Option 1: External Secrets Operator
Use External Secrets Operator to fetch secrets from external providers (AWS Secrets Manager, HashiCorp Vault, etc.).

#### Option 2: Sealed Secrets
Encrypt secrets using Bitnami Sealed Secrets for GitOps workflows.

#### Option 3: Manual Secret Creation
Create secrets manually before deploying:

```bash
# Create database secret
kubectl create secret generic db-secret \
  --from-literal=database_url="postgresql://user:pass@host:port/dbname"

# Create Google API key secret
kubectl create secret generic google-api-key \
  --from-literal=api_key="your-google-api-key"
```

### Environment Variables

Application-specific environment variables are defined in the deployment manifests and can be customized in the Helm values.yaml file.

## Services

The application consists of three main services:

1. **Backend** (FastAPI): Handles API requests, connects to database and Google Gemini
2. **Frontend** (Next.js): User interface, communicates with backend
3. **MCP Server**: Manages task operations

## Ingress Configuration

The ingress controller routes traffic as follows:
- Root path (`/`) goes to the frontend service
- API path (`/api`) goes to the backend service

Make sure your ingress controller is properly configured and accessible.

## Resource Requirements

Default resource requests and limits are defined in the manifests and can be adjusted based on your needs in the Helm values.

## Health Checks

All services have liveness and readiness probes configured:
- Backend: HTTP GET to `/` endpoint
- Frontend: HTTP GET to `/` endpoint
- MCP Server: TCP socket check on port 8000

## Local Development with Minikube

1. Start Minikube:
```bash
minikube start
```

2. Enable ingress addon:
```bash
minikube addons enable ingress
```

3. Deploy using either method above.

4. Access the application:
```bash
minikube service frontend-service --url
```

Or access via the ingress if configured:
```bash
minikube tunnel
```