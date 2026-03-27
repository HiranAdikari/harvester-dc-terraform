# Phase 06 — Monitoring

module "monitoring" {
  source = "../../../../open-cloud-datacenter/modules/monitoring"

  environment        = "lk"
  kubeconfig_path    = var.harvester_kubeconfig_path
  kubeconfig_context = var.harvester_kubeconfig_context

  google_chat_webhook_url = var.google_chat_webhook_url

  disk_usage_warning_pct        = var.disk_usage_warning_pct
  disk_usage_critical_pct       = var.disk_usage_critical_pct
  replica_rebuild_warning_count = var.replica_rebuild_warning_count
  node_cpu_warning_pct          = var.node_cpu_warning_pct
  node_cpu_critical_pct         = var.node_cpu_critical_pct
  node_memory_warning_pct       = var.node_memory_warning_pct
  virt_launcher_stuck_for       = var.virt_launcher_stuck_for
  hp_volume_stuck_for           = var.hp_volume_stuck_for
  runbook_base_url              = var.runbook_base_url
  rancher_url                   = var.rancher_url
  harvester_cluster_id          = var.harvester_cluster_id
}
