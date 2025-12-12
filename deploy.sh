#!/bin/bash

# Build and push Docker image
docker buildx build --platform linux/amd64 --push -t gcr.io/theincheshair/wordpressgae:latest .

# Deploy to Cloud Run with environment variables and service account
gcloud run deploy wordpress \
  --region europe-west1 \
  --platform managed \
