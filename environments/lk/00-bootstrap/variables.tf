variable "harvester_kubeconfig" {
  type        = string
  description = "Path to the Harvester kubeconfig file"
}

variable "rancher_hostname" {
  type        = string
  description = "FQDN of the Rancher server"
}

variable "rancher_lb_ip" {
  type        = string
  description = "IP of the Rancher server VM on the internal bridge network (used for CoreDNS host override)"
  default     = "172.22.0.11"
}

variable "admin_token" {
  type        = string
  description = "Rancher admin API token (format: token-xxxxx:xxxxxxxxxx). Add to secrets.secret.tfvars."
  sensitive   = true
}

variable "image_url" {
  type        = string
  description = "Download URL of the Ubuntu 22.04 LTS cloud image"
  default     = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"
}
