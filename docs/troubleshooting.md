# Troubleshooting

- If `istioctl install` fails: ensure your cluster meets Istio requirements and `kubectl` points to correct context.
- If pods are not injected with sidecars: ensure the `demo` namespace has label `istio-injection=enabled`.
- To check routing weights:

```bash
kubectl -n demo get pods -l app=echo
kubectl -n demo port-forward svc/istio-ingressgateway 8080:80
# in another shell
for i in {1..100}; do curl -s http://localhost:8080/echo | tr -d '\n'; echo; done
```

- To see Envoy configs: `kubectl -n demo get pods` then `kubectl -n demo exec <pod> -c istio-proxy -- curl localhost:15000/config_dump`
