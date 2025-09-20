#!/usr/bin/env bash
set -euo pipefail

# Installs istioctl if not present
if command -v istioctl >/dev/null 2>&1; then
  echo "istioctl already installed: $(istioctl version --remote=false 2>/dev/null || true)"
  exit 0
fi

# minimal istioctl fetch (will download latest stable)
ISTIO_VER="1.20.0" # adjust if needed
OS=$(uname | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)
if [[ $ARCH == "x86_64" ]]; then ARCH="amd64"; fi

TMPDIR=$(mktemp -d)
pushd "$TMPDIR" >/dev/null
curl -L https://github.com/istio/istio/releases/download/$ISTIO_VER/istio-$ISTIO_VER-$OS-$ARCH.tar.gz -o istio.tar.gz
tar xzf istio.tar.gz
sudo mv istio-$ISTIO_VER/bin/istioctl /usr/local/bin/istioctl
popd >/dev/null
rm -rf "$TMPDIR"

echo "istioctl installed at $(which istioctl)"
