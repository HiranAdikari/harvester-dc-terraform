output "avinya_ms_cluster_id" {
  value       = module.avinya_ms_rke2_cluster.cluster_id
  description = "Rancher v2 cluster ID for avinya-ms"
}

output "avinya_ms_cluster_v3_id" {
  value       = module.avinya_ms_rke2_cluster.cluster_v3_id
  description = "Legacy v3 cluster ID for avinya-ms (for role bindings)"
}
