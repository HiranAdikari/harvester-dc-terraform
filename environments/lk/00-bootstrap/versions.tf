terraform {
  required_providers {
    harvester = {
      source  = "harvester/harvester"
      version = "~> 1.7"
    }
    # Required by the bootstrap module for greenfield SSH key generation.
    # In brownfield mode (create_ssh_key = false) no tls resources are created,
    # but the provider must still be declared for Terraform to resolve it.
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}

provider "harvester" {
  kubeconfig = var.harvester_kubeconfig
}
