# PowerShell script to set up secrets for the chatbot application
# This script demonstrates secure secret management practices on Windows

Write-Host "Setting up secrets for the Chatbot application..." -ForegroundColor Green

# Check if kubectl is available
if (!(Get-Command kubectl -ErrorAction SilentlyContinue)) {
    Write-Host "kubectl is required but not installed. Please install kubectl and try again." -ForegroundColor Red
    exit 1
}

# Prompt for secrets securely
Write-Host "Enter your database URL:" -ForegroundColor Yellow
$databaseUrl = Read-Host -AsSecureString
$databaseUrlPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($databaseUrl))

Write-Host "Enter your Google API key:" -ForegroundColor Yellow
$googleApiKey = Read-Host -AsSecureString
$googleApiKeyPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($googleApiKey))

# Validate inputs are not empty
if ([string]::IsNullOrEmpty($databaseUrlPlain) -or [string]::IsNullOrEmpty($googleApiKeyPlain)) {
    Write-Host "Error: Database URL and Google API key are required." -ForegroundColor Red
    exit 1
}

# Encode strings to Base64
function Encode-Base64 {
    param([string]$inputString)
    return [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($inputString))
}

$dbUrlEncoded = Encode-Base64 -inputString $databaseUrlPlain
$apiKeyEncoded = Encode-Base64 -inputString $googleApiKeyPlain

# Create Kubernetes secrets
$secretManifest = @"
apiVersion: v1
kind: Secret
metadata:
  name: db-secret
type: Opaque
data:
  database_url: $dbUrlEncoded
---
apiVersion: v1
kind: Secret
metadata:
  name: google-api-key
type: Opaque
data:
  api_key: $apiKeyEncoded
"@

# Apply the secrets
$secretManifest | kubectl apply -f -

Write-Host "Secrets created successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Now deploy the application:" -ForegroundColor Cyan
Write-Host "kubectl apply -f backend.yaml"
Write-Host "kubectl apply -f frontend.yaml"
Write-Host "kubectl apply -f mcp-server.yaml"
Write-Host "kubectl apply -f ingress.yaml"