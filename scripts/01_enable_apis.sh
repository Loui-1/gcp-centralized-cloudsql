#!/bin/bash
# 01_enable_apis.sh
# Enable required GCP APIs across all projects
# Update project IDs before running

SHARED_DB="core-db-host"
INVOICEFLOW="app-invoiceflow"
TRACKMATE="app-trackmate"
EDUPORTAL="app-eduportal"
SCHEDULEIQ="app-scheduleiq"

echo "==> Enabling APIs on $SHARED_DB..."
gcloud config set project $SHARED_DB
gcloud services enable \
  compute.googleapis.com \
  servicenetworking.googleapis.com \
  sqladmin.googleapis.com \
  cloudresourcemanager.googleapis.com

for PROJECT in $INVOICEFLOW $TRACKMATE $EDUPORTAL $SCHEDULEIQ; do
  echo "==> Enabling APIs on $PROJECT..."
  gcloud config set project $PROJECT
  gcloud services enable \
    compute.googleapis.com \
    servicenetworking.googleapis.com \
    sqladmin.googleapis.com \
    run.googleapis.com
done

echo "==> All APIs enabled."
