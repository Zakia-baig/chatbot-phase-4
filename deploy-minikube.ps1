# PowerShell script to test the chatbot application deployment with Minikube
# This script assumes you have Minikube and kubectl installed

Write-Host "Starting Minikube cluster..." -ForegroundColor Green
minikube start

Write-Host "Enabling required Minikube addons..." -ForegroundColor Green
minikube addons enable ingress
minikube addons enable registry

Write-Host "Building Docker images for the services..." -ForegroundColor Green

# Set Docker environment to use Minikube's Docker daemon
minikube -p minikube docker-env | Invoke-Expression

Write-Host "Building backend image..." -ForegroundColor Yellow
docker build -t chatbot-backend:latest ./backend

Write-Host "Building frontend image..." -ForegroundColor Yellow
docker build -t chatbot-frontend:latest ./frontend

Write-Host "Building MCP server image..." -ForegroundColor Yellow
docker build -t chatbot-mcp-server:latest ./mcp-server

Write-Host "Applying Kubernetes configurations..." -ForegroundColor Green

# Apply secrets (you'll need to customize these with your actual values)
try {
    kubectl apply -f k8s/secrets.yaml
} catch {
    Write-Host "Warning: Secrets applied from template. Update with real values." -ForegroundColor Yellow
}

# Apply other configurations
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/backend.yaml
kubectl apply -f k8s/frontend.yaml
kubectl apply -f k8s/mcp-server.yaml
kubectl apply -f k8s/ingress.yaml

Write-Host "Waiting for deployments to be ready..." -ForegroundColor Green

# Wait for deployments to be ready
kubectl wait --for=condition=ready pod -l app=backend --timeout=300s
kubectl wait --for=condition=ready pod -l app=frontend --timeout=300s
kubectl wait --for=condition=ready pod -l app=mcp-server --timeout=300s

Write-Host "Deployment completed!" -ForegroundColor Green
Write-Host ""
Write-Host "Services status:" -ForegroundColor Cyan
kubectl get svc
Write-Host ""
Write-Host "Pods status:" -ForegroundColor Cyan
kubectl get pods
Write-Host ""
Write-Host "To access the application, run: minikube tunnel (in a separate terminal)" -ForegroundColor White
Write-Host "Then access the application at http://chatbot.local (make sure to add this to your hosts file if needed)" -ForegroundColor White
Write-Host ""
Write-Host "To check logs:" -ForegroundColor White
Write-Host "kubectl logs -l app=backend" -ForegroundColor Gray
Write-Host "kubectl logs -l app=frontend" -ForegroundColor Gray
Write-Host "kubectl logs -l app=mcp-server" -ForegroundColor Gray