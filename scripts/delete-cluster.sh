#!/usr/bin/env bash
set -euo pipefail
PROJECT_ID=${PROJECT_ID:-$(gcloud config get-value project)}
CLUSTER_NAME=${CLUSTER_NAME:-istio-demo-cluster}
ZONE=${ZONE:-us-central1-c}

echo "Deleting cluster $CLUSTER_NAME in $PROJECT_ID"
gcloud container clusters delete "$CLUSTER_NAME" --zone "$ZONE" --project "$PROJECT_ID" --quiet
