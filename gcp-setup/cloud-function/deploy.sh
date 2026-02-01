#!/bin/bash

# Deploy Spectacles Gemini Processor Cloud Function

# Configuration
PROJECT_ID="your-gcp-project-id"
BUCKET_NAME="spectacles-moments-your-name"
FUNCTION_NAME="processSpectaclesVideo"
REGION="us-central1"
GEMINI_API_KEY="your-gemini-api-key"

echo "🚀 Deploying Spectacles Gemini Processor..."
echo "   Project: $PROJECT_ID"
echo "   Bucket: $BUCKET_NAME"
echo "   Region: $REGION"
echo ""

# Set project
gcloud config set project $PROJECT_ID

# Deploy function
gcloud functions deploy $FUNCTION_NAME \
  --gen2 \
  --runtime=nodejs20 \
  --region=$REGION \
  --source=. \
  --entry-point=processSpectaclesVideo \
  --trigger-event-filters="type=google.cloud.storage.object.v1.finalized" \
  --trigger-event-filters="bucket=$BUCKET_NAME" \
  --set-env-vars GEMINI_API_KEY=$GEMINI_API_KEY \
  --max-instances=10 \
  --memory=512MB \
  --timeout=540s

echo ""
echo "✅ Deployment complete!"
echo ""
echo "Test by uploading a video:"
echo "gsutil cp test_video.mp4 gs://$BUCKET_NAME/spectacles/"
echo ""
echo "Check logs:"
echo "gcloud functions logs read $FUNCTION_NAME --region=$REGION --limit=50"
