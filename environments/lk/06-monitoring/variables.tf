variable "harvester_kubeconfig_path" {
  type        = string
  description = "Path to the Harvester kubeconfig file."
  default     = "../00-bootstrap/harvester.kubeconfig"
}

variable "harvester_kubeconfig_context" {
  type        = string
  description = "kubectl context in the Harvester kubeconfig."
  default     = "local"
}

variable "google_chat_webhook_url" {
  type        = string
  sensitive   = true
  description = "Google Chat incoming webhook URL. Store in secrets.secret.tfvars (gitignored)."
}

variable "runbook_base_url" {
  type    = string
  default = "https://wiki.internal/runbooks/harvester"
}

variable "disk_usage_warning_pct" {
  type    = number
  default = 80
}

variable "disk_usage_critical_pct" {
  type    = number
  default = 90
}

variable "replica_rebuild_warning_count" {
  type    = number
  default = 5
}

variable "node_cpu_warning_pct" {
  type    = number
  default = 85
}

variable "node_cpu_critical_pct" {
  type    = number
  default = 95
}

variable "node_memory_warning_pct" {
  type    = number
  default = 85
}

variable "virt_launcher_stuck_for" {
  type    = string
  default = "5m"
}

variable "hp_volume_stuck_for" {
  type    = string
  default = "3m"
}

variable "rancher_url" {
  type        = string
  default     = "https://rancher-lk-prod.wso2.com"
  description = "Base URL of the Rancher server. Combined with harvester_cluster_id to build Rancher-proxied button URLs in alert cards."
}

variable "harvester_cluster_id" {
  type        = string
  default     = "c-v7gvt"
  description = "Rancher cluster ID for the Harvester cluster. Found in Rancher UI → Cluster Management."
}
