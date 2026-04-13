#!/bin/bash
# 04_create_databases.sh
# Create one logical database per application

SHARED_DB_PROJECT_ID="core-db-host"   # replace with your actual project ID
INSTANCE_NAME="central-postgres"

echo "==> Setting postgres root password..."
gcloud sql users set-password postgres \
  --instance=$INSTANCE_NAME \
  --password=Admin1234! \
  --project=$SHARED_DB_PROJECT_ID

for DB in invoiceflow_db trackmate_db eduportal_db scheduleiq_db; do
  echo "==> Creating $DB..."
  gcloud sql databases create $DB \
    --instance=$INSTANCE_NAME \
    --project=$SHARED_DB_PROJECT_ID
done

echo "==> Verifying databases..."
gcloud sql databases list \
  --instance=$INSTANCE_NAME \
  --project=$SHARED_DB_PROJECT_ID

echo "==> All databases created."
