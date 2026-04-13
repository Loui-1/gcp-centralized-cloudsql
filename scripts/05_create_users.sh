#!/bin/bash
# 05_create_users.sh
# Create one dedicated database user per application

SHARED_DB_PROJECT_ID="core-db-host"   # replace with your actual project ID
INSTANCE_NAME="central-postgres"

declare -A USERS=(
  [invoiceflow_user]="InvoiceFlow1234!"
  [trackmate_user]="TrackMate1234!"
  [eduportal_user]="EduPortal1234!"
  [scheduleiq_user]="ScheduleIQ1234!"
)

for USER in "${!USERS[@]}"; do
  echo "==> Creating $USER..."
  gcloud sql users create $USER \
    --instance=$INSTANCE_NAME \
    --password="${USERS[$USER]}" \
    --project=$SHARED_DB_PROJECT_ID
done

echo "==> Verifying users..."
gcloud sql users list \
  --instance=$INSTANCE_NAME \
  --project=$SHARED_DB_PROJECT_ID

echo "==> All users created."
echo "==> NEXT: Connect to Cloud SQL and run sql/isolation.sql"
