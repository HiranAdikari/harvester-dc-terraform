output "prometheus_rule_storage" {
  value = module.monitoring.prometheus_rule_storage_name
}

output "prometheus_rule_vm" {
  value = module.monitoring.prometheus_rule_vm_name
}

output "prometheus_rule_node" {
  value = module.monitoring.prometheus_rule_node_name
}

output "alertmanager_config" {
  value = module.monitoring.alertmanager_config_name
}

output "grafana_dashboard_storage" {
  value = module.monitoring.grafana_dashboard_storage_name
}

output "grafana_dashboard_vm" {
  value = module.monitoring.grafana_dashboard_vm_name
}

output "grafana_dashboard_node" {
  value = module.monitoring.grafana_dashboard_node_name
}
