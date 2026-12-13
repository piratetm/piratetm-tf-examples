# 06 — Managed Kubernetes

An RKE2 cluster (Cilium, Traefik) with a three-node control plane and two worker pools — `general`, and a tainted
`batch` pool with half a CPU guaranteed per node. The kubeconfig is written to `kubeconfig.yaml` (mode 0600) and the
`kubernetes` provider uses it to make a namespace.

* Pool sizes, the control plane size (1, 3 or 5) and the Kubernetes version change in place.
* A pool's tariff, labels and taints are fixed: add a pool under a new name, apply, then remove the old one.
* Creating a cluster takes 15–40 minutes.

```shell
terraform apply
export KUBECONFIG=$PWD/kubeconfig.yaml
kubectl get nodes
```

The kubeconfig is the cluster administrator's (`system:masters`): keep the file and the state private.
