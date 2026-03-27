# ──────────────────────────────────────────────────────────────────────────────
# Phase 03 — Asgardeo Authentication
#
# Depends on:
#   00-bootstrap → outputs.admin_token  (Rancher API token)
#
# What this phase does:
#   1. Registers Rancher as an OIDC relying party in Asgardeo.
#   2. Configures Rancher's Generic OIDC auth provider via rancher2_auth_config_generic_oidc.
#
# To use Azure AD instead of Asgardeo, swap the idp module source to:
#   ../../../modules/identity/providers/azure-ad
# and update the module inputs accordingly. The rancher_oidc module is unchanged.
#
# Run:
#   terraform plan  -var-file=secrets.secret.tfvars
#   terraform apply -var-file=secrets.secret.tfvars
#
# NOTE: dev_overrides is active for asgardeo/asgardeo.
#   Do NOT run terraform init — use: terraform providers lock rancher/rancher2
# ──────────────────────────────────────────────────────────────────────────────

# ── Remote state: pull Rancher admin token from phase 00-bootstrap ────────────
data "terraform_remote_state" "bootstrap" {
  backend = "local"
  config = {
    path = "../00-bootstrap/terraform.tfstate"
  }
}

# ── Providers ────────────────────────────────────────────────────────────────
provider "asgardeo" {
  org_name      = var.asgardeo_org_name
  client_id     = var.asgardeo_client_id
  client_secret = var.asgardeo_client_secret
}

provider "rancher2" {
  api_url   = var.rancher_url
  token_key = data.terraform_remote_state.bootstrap.outputs.admin_token
  insecure  = var.rancher_insecure
}

# ── Step 1: Register Rancher as an OIDC application in the identity provider ──
module "idp" {
  source = "../../../modules/identity/providers/asgardeo"

  org_name             = var.asgardeo_org_name
  app_name             = var.app_name
  description          = "Rancher Manager SSO via Asgardeo. Managed by Terraform."
  access_url           = "${var.rancher_url}/dashboard"
  callback_urls        = ["${var.rancher_url}/verify-auth"]
  allowed_origins      = [var.rancher_url]
  logout_redirect_urls = ["${var.rancher_url}/dashboard/auth/logout"]
  skip_consent         = var.skip_consent
}

# ── Step 2: Configure Rancher's Generic OIDC provider ────────────────────────
module "rancher_oidc" {
  source = "../../../modules/identity/rancher-oidc"

  client_id            = module.idp.client_id
  client_secret        = module.idp.client_secret
  issuer_url           = module.idp.issuer_url
  auth_endpoint        = module.idp.auth_endpoint
  token_endpoint       = module.idp.token_endpoint
  jwks_url             = module.idp.jwks_url
  rancher_callback_url = "${var.rancher_url}/verify-auth"
}
