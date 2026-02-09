# Script to test the chatbot application deployment with Minikube
# This script assumes you have Minikube and kubectl installed

echo "Starting Minikube cluster..."
minikube start

echo "Enabling required Minikube addons..."
minikube addons enable ingress
minikube addons enable registry

echo "Building Docker images for the services..."

# Set Docker environment to use Minikube's Docker daemon
eval $(minikube -p minikube docker-env)

echo "Building backend image..."
docker build -t chatbot-backend:latest ./backend

echo "Building frontend image..."
docker build -t chatbot-frontend:latest ./frontend

echo "Building MCP server image..."
docker build -t chatbot-mcp-server:latest ./mcp-server

echo "Applying Kubernetes configurations..."

# Apply secrets (you'll need to customize these with your actual values)
kubectl apply -f k8s/secrets.yaml || echo "Warning: Secrets applied from template. Update with real values."

# Apply other configurations
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/backend.yaml
kubectl apply -f k8s/frontend.yaml
kubectl apply -f k8s/mcp-server.yaml
kubectl apply -f k8s/ingress.yaml

echo "Waiting for deployments to be ready..."

# Wait for deployments to be ready
kubectl wait --for=condition=ready pod -l app=backend --timeout=300s
kubectl wait --for=condition=ready pod -l app=frontend --timeout=300s
kubectl wait --for=condition=ready pod -l app=mcp-server --timeout=300s

echo "Deployment completed!"
echo ""
echo "Services status:"
kubectl get svc
echo ""
echo "Pods status:"
kubectl get pods
echo ""
echo "To access the application, run: minikube tunnel (in a separate terminal)"
echo "Then access the application at http://chatbot.local (make sure to add this to your hosts file if needed)"
echo ""
echo "To check logs:"
echo "kubectl logs -l app=backend"
echo "kubectl logs -l app=frontend"
echo "kubectl logs -l app=mcp-server"