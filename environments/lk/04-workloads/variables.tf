variable "harvester_kubeconfig_path" {
  type        = string
  description = "Path to the Harvester cluster kubeconfig file (used by the harvester provider)"
}

variable "harvester_cloud_credential_id" {
  type        = string
  sensitive   = true
  description = "Harvester cloud credential secret name (cattle-global-data:cc-xxxx)"
}

variable "node_password" {
  type        = string
  sensitive   = true
  description = "Password for the ubuntu user on every cluster node VM"
}

variable "ntp_server" {
  type        = string
  description = "NTP server address written into /etc/systemd/timesyncd.conf on each node"
  default     = "192.168.8.254"
}

variable "ssh_authorized_keys" {
  type        = list(string)
  description = "List of SSH public keys injected into every node VM via cloud-init"
  default     = []
}

variable "avinya_ms_cloud_provider_secret" {
  type        = string
  description = "Secret name (without 'fleet-default:' prefix) for the avinya-ms Harvester cloud-provider-config"
  default     = ""
}

variable "etcd_s3_credential_id" {
  type        = string
  sensitive   = true
  description = "Cloud credential secret name (cattle-global-data:cc-xxxx) for etcd S3 backups (wso2-harvester-backups bucket)"
  default     = ""
}

variable "etcd_s3_credential_id_lk_dc" {
  type        = string
  sensitive   = true
  description = "Cloud credential secret name (cattle-global-data:cc-xxxx) for etcd S3 backups (lk-dc-cluster-bkps bucket)"
  default     = ""
}
