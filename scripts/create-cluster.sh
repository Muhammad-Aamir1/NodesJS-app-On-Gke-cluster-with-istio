#!/usr/bin/env bash
set -euo pipefail

# Edit these before running or pass env variables
PROJECT_ID=${PROJECT_ID:-$(gcloud config get-value project)}
CLUSTER_NAME=${CLUSTER_NAME:-istio-demo-cluster}
ZONE=${ZONE:-us-central1-c}
NUM_NODES=${NUM_NODES:-3}
MACHINE=${MACHINE:-n1-standard-2}

echo "Creating GKE cluster: $CLUSTER_NAME in project $PROJECT_ID"

gcloud container clusters create "$CLUSTER_NAME"       --zone "$ZONE"       --num-nodes "$NUM_NODES"       --machine-type "$MACHINE"       --enable-ip-alias       --addons HorizontalPodAutoscaling,HttpLoadBalancing       --project "$PROJECT_ID"

# get credentials
gcloud container clusters get-credentials "$CLUSTER_NAME" --zone "$ZONE" --project "$PROJECT_ID"

echo "Cluster created and kubeconfig set."
