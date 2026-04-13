#!/bin/bash
# 02_private_services_access.sh
# Set up Private Services Access on the host project VPC
# Allows Cloud SQL to receive a private IP only

SHARED_DB_PROJECT_ID="core-db-host"   # replace with your actual project ID

echo "==> Setting project to $SHARED_DB_PROJECT_ID..."
gcloud config set project $SHARED_DB_PROJECT_ID

echo "==> Allocating private IP range for Google managed services..."
gcloud compute addresses create google-managed-services-default \
  --global \
  --purpose=VPC_PEERING \
  --prefix-length=16 \
  --network=default \
  --project=$SHARED_DB_PROJECT_ID

echo "==> Peering range with Google Service Networking..."
gcloud services vpc-peerings connect \
  --service=servicenetworking.googleapis.com \
  --ranges=google-managed-services-default \
  --network=default \
  --project=$SHARED_DB_PROJECT_ID

echo "==> Private Services Access configured. Wait ~60s before running next script."
