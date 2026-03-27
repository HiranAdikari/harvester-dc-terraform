variable "rancher_url" {
  type        = string
  description = "URL of the Rancher server"
}

variable "harvester_kubeconfig_path" {
  type        = string
  description = "Path to the Harvester kubeconfig file"
  default     = "../00-bootstrap/harvester.kubeconfig"
}

variable "harvester_cluster_name" {
  type        = string
  description = "Name for the Harvester cluster in Rancher"
  default     = "harvester-hci"
}

variable "cloud_credential_name" {
  type        = string
  description = "Display name for the Harvester cloud credential in Rancher"
  default     = "harvester-local-creds"
}

variable "cluster_labels" {
  type        = map(string)
  description = "Additional labels to set on the Harvester cluster object in Rancher"
  default     = {}
}

variable "manage_feature_flags" {
  type    = bool
  default = true
}

variable "create_cloud_credential" {
  type    = bool
  default = true
}

variable "apply_registration" {
  type    = bool
  default = true
}

variable "manage_app" {
  type    = bool
  default = true
}

