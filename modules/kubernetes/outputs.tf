output "cluster_id" {
  value = piratetm_kubernetes_cluster.this.id
}

output "api_url" {
  value = piratetm_kubernetes_cluster.this.api_url
}

output "kubeconfig" {
  value     = piratetm_kubernetes_cluster.this.kubeconfig
  sensitive = true
}
