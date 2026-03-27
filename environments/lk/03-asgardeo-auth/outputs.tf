output "client_id" {
  description = "OAuth2 client ID from the identity provider. Already configured in Rancher."
  value       = module.idp.client_id
}

output "client_secret" {
  description = "OAuth2 client secret. Sensitive — stored in Terraform state."
  value       = module.idp.client_secret
  sensitive   = true
}

output "issuer_url" {
  description = "OIDC issuer URL configured in Rancher."
  value       = module.idp.issuer_url
}

output "discovery_url" {
  description = "OIDC well-known discovery URL for manual verification."
  value       = module.idp.discovery_url
}
