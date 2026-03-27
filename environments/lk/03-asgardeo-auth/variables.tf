variable "asgardeo_org_name" {
  type        = string
  description = "Asgardeo organisation name (the subdomain part of your Asgardeo URL)."
}

variable "asgardeo_client_id" {
  type        = string
  description = "Client ID of the Asgardeo M2M application used to manage applications via API."
  sensitive   = true
}

variable "asgardeo_client_secret" {
  type        = string
  description = "Client secret of the Asgardeo M2M application."
  sensitive   = true
}

variable "rancher_url" {
  type        = string
  description = "Base HTTPS URL of the Rancher Manager instance (e.g. https://rancher.lk.internal)."
}

variable "rancher_insecure" {
  type        = bool
  description = "Skip TLS verification for the Rancher API (for self-signed certs)."
  default     = true
}

variable "app_name" {
  type        = string
  description = "Display name for the Asgardeo application representing Rancher."
  default     = "rancher-lk"
}

variable "skip_consent" {
  type        = bool
  description = "Skip Asgardeo login/logout consent screens for seamless SSO."
  default     = true
}
