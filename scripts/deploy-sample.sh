#!/usr/bin/env bash
set -euo pipefail

# Apply Istio demo profile (if not installed already)
if ! istioctl version --remote=false >/dev/null 2>&1; then
  echo "Installing Istio (demo profile)."
  istioctl install --set profile=demo -y
fi

kubectl apply -f k8s/00-namespace.yaml
# Label namespace for automatic sidecar injection
kubectl label namespace demo istio-injection=enabled --overwrite || true
kubectl apply -f k8s/app/echo-v1-deployment.yaml
kubectl apply -f k8s/app/echo-v2-deployment.yaml
kubectl apply -f k8s/app/echo-service.yaml
kubectl apply -f k8s/destinationrule.yaml
kubectl apply -f k8s/gateway.yaml
kubectl apply -f k8s/virtualservice-weighted.yaml
kubectl apply -f k8s/virtualservice-fault-inject.yaml
kubectl apply -f k8s/virtualservice-timeout-retry.yaml

echo "Resources applied. You can port-forward the ingress gateway or get external IPs."

kubectl -n istio-system get svc istio-ingressgateway
kubectl -n demo get all
