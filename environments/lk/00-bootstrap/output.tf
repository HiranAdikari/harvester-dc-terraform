output "rancher_hostname" {
  value       = var.rancher_hostname
  description = "FQDN of the Rancher server"
}

output "rancher_url" {
  value       = "https://${var.rancher_hostname}"
  description = "Full URL of the Rancher server"
}

output "rancher_lb_ip" {
  value       = var.rancher_lb_ip
  description = "IP of the Rancher VM on the internal bridge network (for CoreDNS host override)"
}

output "admin_token" {
  value       = var.admin_token
  sensitive   = true
  description = "Rancher admin API token passed through for downstream layers"
}
