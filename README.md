# Advanced Traffic Management with Istio on GKE

This repository contains manifests and scripts to install Istio on a GKE cluster and demonstrate advanced traffic management features: weighted routing (canary), fault injection, timeouts, and retries.

## Prerequisites
- Google Cloud SDK (`gcloud`) installed and authenticated
- `kubectl` installed
- `istioctl` (this repo includes a script to install it)
- A GCP project with billing enabled
- Recommended: a GKE cluster (minimum: 3 nodes, n1-standard-2) with Kubernetes v1.26+ (check Istio compatibility)

## Quick start (recommended)
1. Clone repo

```bash
git clone <your-repo-url>
cd <repo-name>
```

2. Make scripts executable

```bash
chmod +x scripts/*.sh
```

3. (Optional) Create a GKE cluster using the helper (edit variables inside `scripts/create-cluster.sh`)

```bash
./scripts/create-cluster.sh
```

4. Install istioctl (if you don't already have it)

```bash
./scripts/istioctl-install.sh
```

5. Deploy Istio base and ingress gateway

Follow script prompts or run:

```bash
istioctl install --set profile=demo -y
```

6. Deploy the sample app and Istio resources

```bash
./scripts/deploy-sample.sh
```

7. Test traffic routing

- Forward Istio ingress gateway to localhost for convenience:

```bash
kubectl -n istio-system port-forward svc/istio-ingressgateway 8080:80
```

- Open `http://localhost:8080/echo` repeatedly and observe responses changing according to the VirtualService rules (90/10 split, faults, etc.)

## What this repo contains
- `k8s/app`: Two versions of a simple HTTP echo app (v1 and v2). They return different text so you can observe routing.
- `k8s/virtualservice-*`: VirtualService examples:
  - `virtualservice-weighted.yaml` — 90/10 routing for canary deploy
  - `virtualservice-fault-inject.yaml` — demonstrates abort/fault injection
  - `virtualservice-timeout-retry.yaml` — configures timeouts and retries
- `k8s/gateway.yaml` — Istio Gateway exposing the app via Istio ingress
- `scripts` — automation helpers to install Istio, create/delete cluster, deploy app and cleanup

## Cleanup
- To delete cluster (if you created it with script):

```bash
./scripts/delete-cluster.sh
```

- To teardown Istio and k8s resources:

```bash
./scripts/teardown.sh
```

## Notes & tips
- This repo uses `hashicorp/http-echo` image for demonstration because it's small and configurable.
- For production use, pick the appropriate Istio profile and harden the Gateway and mTLS policies.
