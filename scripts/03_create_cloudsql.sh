#!/bin/bash
# 03_create_cloudsql.sh
# Create shared Cloud SQL PostgreSQL instance with private IP only

SHARED_DB_PROJECT_ID="core-db-host"   # replace with your actual project ID
INSTANCE_NAME="central-postgres"
REGION="us-central1"

echo "==> Creating Cloud SQL instance: $INSTANCE_NAME..."
gcloud sql instances create $INSTANCE_NAME \
  --database-version=POSTGRES_15 \
  --tier=db-f1-micro \
  --region=$REGION \
  --no-assign-ip \
  --network=projects/$SHARED_DB_PROJECT_ID/global/networks/default \
  --availability-type=zonal \
  --project=$SHARED_DB_PROJECT_ID

echo "==> Verifying instance (should show PRIVATE only — no PUBLIC)..."
gcloud sql instances describe $INSTANCE_NAME \
  --project=$SHARED_DB_PROJECT_ID \
  --format="value(ipAddresses)"

echo "==> Cloud SQL instance created."
