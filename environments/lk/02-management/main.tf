# 0. Pull Phase 0 (Bootstrap) state for dynamic resource discovery
data "terraform_remote_state" "bootstrap" {
  backend = "local"

  config = {
    path = "../00-bootstrap/terraform.tfstate"
  }
}

# 2. Configure authenticated Rancher provider using token from phase 00-bootstrap
provider "rancher2" {
  api_url   = var.rancher_url
  token_key = data.terraform_remote_state.bootstrap.outputs.admin_token
  insecure  = false
}

# 3. Configure Harvester Provider for direct settings automation
provider "harvester" {
  kubeconfig = var.harvester_kubeconfig_path
}

# 5. Cluster-level custom role templates (created once, shared across all tenant spaces)
# Not yet applied to production — uncomment when role templates are needed.
# module "cluster_roles" {
#   source = "../../../../open-cloud-datacenter/modules/management/cluster-roles"
# }

# 6. Tenant spaces — one module call per product team.
# Bind each group to the roles they need; mix built-in and custom role IDs freely.
# module "tenant_space_iam" {
#   source = "../../../../open-cloud-datacenter/modules/management/tenant-space"

#   cluster_id    = module.harvester_integration.harvester_cluster_id
#   project_name  = "iam-team"
#   cpu_limit     = "8"
#   memory_limit  = "16Gi"
#   storage_limit = "200Gi"

#   group_role_bindings = [
#     # Full project member access for the IAM team
#     {
#       group_principal_id = var.iam_team_group_id
#       role_template_id   = "project-member"
#     },
#     # Read-only VM metrics for the IAM team (Harvester dashboard graphs)
#     {
#       group_principal_id = var.iam_team_group_id
#       role_template_id   = module.cluster_roles.vm_metrics_observer_role_id
#     },
#   ]

#   depends_on = [module.harvester_integration]
# }

# 7. Harvester Integration module
module "harvester_integration" {
  source = "../../../../open-cloud-datacenter/modules/management/harvester-integration"
  providers = {
    rancher2  = rancher2
    harvester = harvester
  }
  harvester_kubeconfig    = file(var.harvester_kubeconfig_path)
  harvester_cluster_name  = var.harvester_cluster_name
  cloud_credential_name   = var.cloud_credential_name
  cluster_labels          = var.cluster_labels
  manage_feature_flags    = var.manage_feature_flags
  create_cloud_credential = var.create_cloud_credential
  apply_registration      = var.apply_registration
  manage_app              = var.manage_app
}
