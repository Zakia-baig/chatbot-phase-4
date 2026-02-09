#!/bin/bash
# Script to set up secrets for the chatbot application
# This script demonstrates secure secret management practices

echo "Setting up secrets for the Chatbot application..."

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "kubectl is required but not installed. Please install kubectl and try again."
    exit 1
fi

# Function to encode in base64 safely
encode_base64() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        echo -n "$1" | base64
    else
        # Linux and others
        echo -n "$1" | base64 -w 0
    fi
}

# Prompt for secrets (do not echo to terminal)
read -s -p "Enter your database URL: " DATABASE_URL
echo
read -s -p "Enter your Google API key: " GOOGLE_API_KEY
echo

# Validate inputs are not empty
if [ -z "$DATABASE_URL" ] || [ -z "$GOOGLE_API_KEY" ]; then
    echo "Error: Database URL and Google API key are required."
    exit 1
fi

# Create Kubernetes secrets
cat <<EOF | kubectl apply -f -
apiVersion: v1
kind: Secret
metadata:
  name: db-secret
type: Opaque
data:
  database_url: $(encode_base64 "$DATABASE_URL")
---
apiVersion: v1
kind: Secret
metadata:
  name: google-api-key
type: Opaque
data:
  api_key: $(encode_base64 "$GOOGLE_API_KEY")
EOF

echo "Secrets created successfully!"
echo ""
echo "Now deploy the application:"
echo "kubectl apply -f backend.yaml"
echo "kubectl apply -f frontend.yaml"
echo "kubectl apply -f mcp-server.yaml"
echo "kubectl apply -f ingress.yaml"