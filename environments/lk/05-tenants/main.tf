# ── Tenant Spaces ─────────────────────────────────────────────────────────────
# One module call per tenant/team.
# Each module creates:
#   - A Rancher project (quota boundary, RBAC scope)
#   - All Kubernetes namespaces for that team (workload + network namespaces)
#   - Optional: project role template bindings for group → role access
#
# Dependency ordering for new tenants:
#   1. Add module block here → apply → project + namespaces exist
#   2. Add harvester_network + cluster modules in 04-workloads → apply
#
# Import commands are listed above each module for brownfield reference.
# Import: terraform import module.<name>.rancher2_project.this c-v7gvt:<project_id>
# Import: terraform import 'module.<name>.rancher2_namespace.this["<ns>"]' c-v7gvt:<project_id>.<ns>

locals {
  harvester_cluster_id = "c-v7gvt"
}

# ── iaas ──────────────────────────────────────────────────────────────────────
# NOTE: Rancher project p-mmb4k no longer exists — it was deleted but the
# 'iaas' and 'iaas-net' namespaces still carry the stale projectId label.
# To onboard: uncomment, apply to create a fresh project, then re-label the
# namespaces (or delete+recreate) to assign them to the new project ID,
# then import the namespaces.
#
# module "iaas_space" {
#   source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
#   cluster_id   = local.harvester_cluster_id
#   project_name = "iaas"
#   namespaces   = ["iaas", "iaas-net"]
# }

# ── wso2-rnd ──────────────────────────────────────────────────────────────────
# Project p-j8ks6. WSO2 R&D sandbox.
module "wso2_rnd_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "wso2-rnd"
  namespaces   = ["wso2-rnd"]
}

# ── ballerina-central (bc) ────────────────────────────────────────────────────
# Project p-8vtpk. Ballerina Central non-prod environments.
module "ballerina_central_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "ballerina-central"
  namespaces   = ["bc-dev", "bc-stg", "bc-nonprod-net"]
}

# ── WSO2 Cloud ────────────────────────────────────────────────────────────────
# Project p-hq4nm. Cloud control plane, data plane, and microservices.
module "cloud_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "WSO2 Cloud"
  namespaces   = ["cloud-cp", "cloud-cp-net", "cloud-dp", "cloud-dp-net", "cloud-ms", "cloud-ms-net"]
}

# ── choreo-cp ─────────────────────────────────────────────────────────────────
# Project p-6cwmb. Choreo control plane.
module "choreo_cp_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "choreo-cp"
  namespaces   = ["choreo-cp", "choreo-cp-net"]
}

# ── choreo-cloud-dp ───────────────────────────────────────────────────────────
# Project p-6qhgz. Choreo cloud data plane.
module "choreo_cdp_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "choreo-cloud-dp"
  namespaces   = ["choreo-cdp", "choreo-cdp-net"]
}

# ── choreo-private-dp ─────────────────────────────────────────────────────────
# Project p-5844p. Choreo private data plane (dev, stg environments).
module "choreo_pdp_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "choreo-private-dp"
  namespaces   = ["choreo-dev-pdp", "choreo-stg-pdp", "choreo-nonprod-pdp-net"]
}

# ── avinya-lsf-ldf ────────────────────────────────────────────────────────────
# Project p-mzktn. Avinya LSF/LDF prod, db, and ms tiers.
module "avinya_lsf_ldf_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "avinya-lsf-ldf"
  namespaces = [
    "avinya-lsf-ldf-prod", "avinya-lsf-ldf-db", "avinya-lsf-ldf-ms",
    "avinya-lsf-ldf-prod-net", "avinya-lsf-ldf-db-net", "avinya-lsf-ldf-ms-net",
  ]
}

# Project p-5844p. Choreo private data plane (dev, stg environments).
module "internal_apps_space" {
  source       = "../../../../open-cloud-datacenter/modules/management/tenant-space"
  cluster_id   = local.harvester_cluster_id
  project_name = "wso2-digital"
  namespaces   = ["internal-apps-pdp-nonprod"]
}
