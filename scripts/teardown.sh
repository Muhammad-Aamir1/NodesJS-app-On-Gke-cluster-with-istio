#!/usr/bin/env bash
set -euo pipefail
kubectl delete -f k8s/virtualservice-timeout-retry.yaml || true
kubectl delete -f k8s/virtualservice-fault-inject.yaml || true
kubectl delete -f k8s/virtualservice-weighted.yaml || true
kubectl delete -f k8s/gateway.yaml || true
kubectl delete -f k8s/destinationrule.yaml || true
kubectl delete -f k8s/app/echo-service.yaml || true
kubectl delete -f k8s/app/echo-v1-deployment.yaml || true
kubectl delete -f k8s/app/echo-v2-deployment.yaml || true
kubectl delete -f k8s/01-sidecar-injection.yaml || true
kubectl delete -f k8s/00-namespace.yaml || true

# Optionally uninstall istio
# istioctl x uninstall --purge -y
