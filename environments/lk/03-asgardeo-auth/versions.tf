terraform {
  required_providers {
    asgardeo = {
      source = "asgardeo/asgardeo"
      # Version constraint is informational only while dev_overrides is active.
      # Remove once the provider is published to the Terraform Registry.
      version = "~> 0.1"
    }
    rancher2 = {
      source = "rancher/rancher2"
      # v13.1.4 is the first stable release to include rancher2_auth_config_generic_oidc.
      # The v8.x line was never updated with this resource.
      version = "~> 13.1"
    }
  }
}
