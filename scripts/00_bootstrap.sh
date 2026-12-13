#!/usr/bin/env bash
# Run ONCE in Cloud Shell, before any Terraform.
# Creates what Terraform cannot create for itself: enabled APIs and the remote-state bucket.
# Usage: bash scripts/00_bootstrap.sh <PROJECT_ID>
set -euo pipefail
PROJECT_ID="${1:?usage: bash scripts/00_bootstrap.sh <PROJECT_ID>}"
REGION="asia-south1"
STATE_BUCKET="${PROJECT_ID}-tfstate"

gcloud config set project "$PROJECT_ID"

echo ">> Enabling APIs (free to enable; only resources cost money)"
gcloud services enable \
  storage.googleapis.com bigquery.googleapis.com sqladmin.googleapis.com \
  datastream.googleapis.com pubsub.googleapis.com dataflow.googleapis.com \
  dataproc.googleapis.com compute.googleapis.com secretmanager.googleapis.com \
  iam.googleapis.com iamcredentials.googleapis.com sts.googleapis.com \
  cloudresourcemanager.googleapis.com datacatalog.googleapis.com \
  logging.googleapis.com monitoring.googleapis.com

echo ">> Creating Terraform state bucket gs://${STATE_BUCKET}"
if ! gcloud storage buckets describe "gs://${STATE_BUCKET}" >/dev/null 2>&1; then
  gcloud storage buckets create "gs://${STATE_BUCKET}" \
    --location="$REGION" --uniform-bucket-level-access --public-access-prevention
fi
# versioning = every state change is kept, so a bad apply can be rolled back
gcloud storage buckets update "gs://${STATE_BUCKET}" --versioning

echo ""
echo "Done. Next:"
echo "  cd terraform/envs/dev && cp dev.tfvars.example dev.tfvars   # then edit it"
echo "  terraform init -backend-config=\"bucket=${STATE_BUCKET}\""
