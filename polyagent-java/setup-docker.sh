#!/bin/bash

echo "🐳 Setting up Polyagent with Docker and Google Cloud CLI"
echo "=================================================="

# Create the gemini_json directory if it doesn't exist
mkdir -p gemini_json

echo "📋 Step 1: Get your Google Cloud Service Account Key"
echo "1. Go to: https://console.cloud.google.com/iam-admin/serviceaccounts"
echo "2. Select your project: \${GCP_PROJECT_ID}"
echo "3. Click 'Create Service Account'"
echo "4. Name: polyagent-service-account"
echo "5. Add role: 'Vertex AI User'"
echo "6. Click 'Create and Continue' -> 'Done'"
echo "7. Click on the service account name"
echo "8. Go to 'Keys' tab -> 'Add Key' -> 'Create new key' -> 'JSON'"
echo "9. Download and rename to 'polyagent-service-account.json'"
echo "10. Place it in the 'gemini_json/' folder"
echo ""

# Check if the key file exists
if [ -f "gemini_json/polyagent-service-account.json" ]; then
    echo "✅ Service account key found!"
    echo ""
    echo "🚀 Step 2: Build and run with Docker Compose"
    echo "docker-compose up --build"
    echo ""
    echo "📝 Step 3: Test the API"
    echo "curl http://localhost:8080/api/agent/test"
    echo "curl -X POST http://localhost:8080/api/agent/ask -H 'Content-Type: application/json' -d '\"What is LangChain4j?\"'"
else
    echo "❌ Service account key not found!"
    echo "Please place 'polyagent-service-account.json' in the 'gemini_json/' folder first."
    echo ""
    echo "After placing the file, run this script again or run:"
    echo "docker-compose up --build"
fi
