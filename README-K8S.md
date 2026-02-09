# Chatbot Application - Kubernetes Deployment

This guide explains how to deploy the Todo AI Chatbot application to Kubernetes using Minikube and Helm.

## Overview

The application consists of three main services:
- **Backend**: FastAPI application handling API requests and AI integration
- **Frontend**: Next.js React application providing the user interface
- **MCP Server**: Service managing task operations

## Prerequisites

- Docker
- Minikube (or any Kubernetes cluster)
- kubectl
- Helm
- Git

## Quick Start with Minikube

### 1. Start Minikube

```bash
minikube start
```

### 2. Enable required addons

```bash
minikube addons enable ingress
```

### 3. Set up secrets

Create secrets for database URL and Google API key:

```bash
# On Windows (PowerShell)
./setup-secrets.ps1

# On Linux/macOS
./setup-secrets.sh
```

### 4. Build and deploy with Minikube

```bash
# On Windows (PowerShell)
./deploy-minikube.ps1

# On Linux/macOS
./deploy-minikube.sh
```

### 5. Access the application

Run in a separate terminal:
```bash
minikube tunnel
```

Access the application at `http://chatbot.local`

## Alternative: Using Helm

### 1. Navigate to the Helm chart directory

```bash
cd helm/chatbot
```

### 2. Update values.yaml with your configuration

Edit the `values.yaml` file to set your database URL and Google API key:

```yaml
secrets:
  databaseUrl: "your-database-url-here"
  googleApiKey: "your-google-api-key-here"
```

### 3. Install the chart

```bash
helm install chatbot-release .
```

## Configuration Options

### Custom Values

You can customize the deployment by creating a custom values file:

```bash
helm install chatbot-release -f my-values.yaml .
```

### Scaling

Adjust the number of replicas in values.yaml:

```yaml
backend:
  replicaCount: 2
frontend:
  replicaCount: 2
mcpServer:
  replicaCount: 2
```

## Security Best Practices

### Secrets Management

For production deployments, consider using:

1. **External Secrets Operator**: Fetch secrets from external providers
2. **Sealed Secrets**: Encrypt secrets for GitOps workflows
3. **HashiCorp Vault**: Enterprise-grade secrets management

### Network Security

- Use network policies to restrict traffic between services
- Implement TLS for all communications
- Use RBAC to limit service account permissions

## Troubleshooting

### Check Pod Status

```bash
kubectl get pods
kubectl describe pod <pod-name>
```

### View Logs

```bash
kubectl logs -l app=backend
kubectl logs -l app=frontend
kubectl logs -l app=mcp-server
```

### Port Forwarding for Testing

```bash
kubectl port-forward svc/backend-service 8000:8000
kubectl port-forward svc/frontend-service 3000:3000
```

## Cleanup

To remove the deployment:

```bash
# If deployed with Helm
helm uninstall chatbot-release

# If deployed with raw manifests
kubectl delete -f k8s/
```

## Development Workflow

1. Make changes to the application code
2. Rebuild Docker images
3. Update image tags in Kubernetes manifests or Helm values
4. Redeploy using the same commands

For rapid development, consider using tools like Skaffold or Tilt for automated rebuilds and deployments.

## Production Considerations

- Use persistent volumes for database storage
- Implement proper monitoring and logging
- Set up backup and disaster recovery procedures
- Configure resource quotas and limits appropriately
- Use production-grade ingress controllers
- Implement CI/CD pipelines for automated deployments