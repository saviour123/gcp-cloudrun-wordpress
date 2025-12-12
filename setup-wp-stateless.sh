#!/bin/bash
set -e

PROJECT_ID="<REPLACE_THIS_WITH_YOUR_PROJECT_ID>"
BUCKET_NAME="$PROJECT_ID-wordpress-media"
SERVICE_ACCOUNT_NAME="wordpress-media-storage"
SERVICE_ACCOUNT_EMAIL="${SERVICE_ACCOUNT_NAME}@${PROJECT_ID}.iam.gserviceaccount.com"
KEY_FILE="wordpress-media-key.json"
REGION="europe-west1"

echo "Setting up WP Stateless for ${PROJECT_ID}..."

# Create bucket
gcloud storage buckets create gs://${BUCKET_NAME} --project=${PROJECT_ID} --location=${REGION} --uniform-bucket-level-access

# Create service account
gcloud iam service-accounts create ${SERVICE_ACCOUNT_NAME} --display-name="WordPress Media Storage" --project=${PROJECT_ID}

# Grant permissions
gcloud projects add-iam-policy-binding ${PROJECT_ID} --member="serviceAccount:${SERVICE_ACCOUNT_EMAIL}" --role="roles/storage.objectAdmin" --condition=None

# Create key file
gcloud iam service-accounts keys create ${KEY_FILE} --iam-account=${SERVICE_ACCOUNT_EMAIL} --project=${PROJECT_ID}

echo "✓ Setup complete! Key file: ${KEY_FILE}"
