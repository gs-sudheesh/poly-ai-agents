#!/bin/bash

echo "Setting up Google Cloud authentication for Polyagent..."

# Create the gemini_json directory if it doesn't exist
mkdir -p gemini_json

echo "Please follow these steps:"
echo "1. Go to: https://console.cloud.google.com/iam-admin/serviceaccounts"
echo "2. Select your project"
echo "3. Click 'Create Service Account'"
echo "4. Name: polyagent-service-account"
echo "5. Add role: 'Vertex AI User'"
echo "6. Click 'Create and Continue'"
echo "7. Click 'Done'"
echo "8. Click on the service account name"
echo "9. Go to 'Keys' tab"
echo "10. Click 'Add Key' -> 'Create new key' -> 'JSON'"
echo "11. Download the JSON file"
echo "12. Rename it to 'polyagent-service-account.json'"
echo "13. Place it in the 'gemini_json/' folder"
echo ""
echo "After placing the file, run:"
echo "export GOOGLE_APPLICATION_CREDENTIALS=\$(pwd)/gemini_json/polyagent-service-account.json"
echo "export GCP_PROJECT_ID=your-actual-project-id"
echo "export GCP_LOCATION=us-central1"
echo "./gradlew bootRun"
