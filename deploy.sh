#!/bin/bash

# Build and push Docker image
docker buildx build --platform linux/amd64 --push -t gcr.io/<PROJECT_ID>/wordpressgcs:latest .

# Deploy to Cloud Run with environment variables and service account
gcloud run deploy wordpress \
  --region europe-west1 \
  --platform managed \
  --image gcr.io/<PROJECT_ID>/wordpressgcs:latest \
  --port 80 \
  --allow-unauthenticated \
  --service-account wordpress-media-storage@<PROJECT_ID>.iam.gserviceaccount.com \
  --set-env-vars "DB_HOST=<DB_HOST>" \
  --set-env-vars "DB_NAME=<DB_NAME>" \
  --set-env-vars "DB_USER=<DB_USER>" \
  --set-env-vars "DB_PASSWORD=<DB_PASSWORD>" \