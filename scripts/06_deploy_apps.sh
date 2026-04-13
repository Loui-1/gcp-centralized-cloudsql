#!/bin/bash
# 06_deploy_apps.sh
# Create service accounts and deploy each app to Cloud Run
# with Cloud SQL Auth Proxy sidecar for private DB connectivity

SHARED_DB_PROJECT_ID="core-db-host"   # replace with your actual project ID
INSTANCE_CONNECTION="core-db-host:us-central1:central-postgres"
REGION="us-central1"
IMAGE="us-docker.pkg.dev/cloudrun/container/hello"   # replace with real app image

deploy_app() {
  local PROJECT=$1
  local SERVICE=$2
  local SA=$3
  local DB_NAME=$4
  local DB_USER=$5
  local DB_PASS=$6

  echo "==> Deploying $SERVICE to $PROJECT..."
  gcloud config set project $PROJECT

  gcloud iam service-accounts create $SA \
    --display-name="$SERVICE Service Account"

  gcloud projects add-iam-policy-binding $SHARED_DB_PROJECT_ID \
    --member="serviceAccount:$SA@$PROJECT.iam.gserviceaccount.com" \
    --role="roles/cloudsql.client"

  gcloud run deploy $SERVICE \
    --image=$IMAGE \
    --region=$REGION \
    --service-account=$SA@$PROJECT.iam.gserviceaccount.com \
    --add-cloudsql-instances=$INSTANCE_CONNECTION \
    --set-env-vars=DB_HOST=127.0.0.1,DB_PORT=5432,DB_NAME=$DB_NAME,DB_USER=$DB_USER,DB_PASS=$DB_PASS \
    --allow-unauthenticated \
    --project=$PROJECT

  echo "==> $SERVICE deployed."
}

deploy_app "app-invoiceflow" "invoiceflow" "invoiceflow-sa" "invoiceflow_db" "invoiceflow_user" "InvoiceFlow1234!"
deploy_app "app-trackmate"   "trackmate"   "trackmate-sa"   "trackmate_db"   "trackmate_user"   "TrackMate1234!"
deploy_app "app-eduportal"   "eduportal"   "eduportal-sa"   "eduportal_db"   "eduportal_user"   "EduPortal1234!"
deploy_app "app-scheduleiq"  "scheduleiq"  "scheduleiq-sa"  "scheduleiq_db"  "scheduleiq_user"  "ScheduleIQ1234!"

echo "==> All apps deployed."
