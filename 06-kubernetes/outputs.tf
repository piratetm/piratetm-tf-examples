output "api_url" {
  value = piratetm_kubernetes_cluster.main.api_url
}

output "kubeconfig_path" {
  value = local_sensitive_file.kubeconfig.filename
}
