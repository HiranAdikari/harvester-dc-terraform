# ── Common node user-data ─────────────────────────────────────────────────────
# Shared cloud-init applied to every cluster node in this environment.
locals {
  node_user_data = <<-YAML
    #cloud-config
    password: ${var.node_password}
    chpasswd: { expire: False }
    ssh_pwauth: True
    package_update: true
    packages:
      - qemu-guest-agent
      - nfs-common
      - net-tools
      - ipvsadm
    write_files:
      - path: /etc/systemd/timesyncd.conf
        content: |
          [Time]
          NTP=${var.ntp_server}
        owner: root:root
        permissions: '0644'
      - path: /etc/sysctl.d/99-inotify.conf
        content: |
          fs.inotify.max_user_watches=524288
          fs.inotify.max_user_instances=8192
          fs.inotify.max_queued_events=65536
        owner: root:root
        permissions: '0644'
      - path: /etc/modules-load.d/ipvs.conf
        content: |
          ip_vs
          ip_vs_rr
          ip_vs_wrr
          ip_vs_sh
          nf_conntrack
        owner: root:root
        permissions: '0644'
    runcmd:
      # Enable qemu-guest-agent
      - - systemctl
        - enable
        - --now
        - qemu-guest-agent.service
      # Load IPVS kernel modules
      - modprobe ip_vs
      - modprobe ip_vs_rr
      - modprobe ip_vs_wrr
      - modprobe ip_vs_sh
      - modprobe nf_conntrack
      # Apply sysctl inotify settings
      - sysctl --system
      # Configure and restart NTP
      - systemctl restart systemd-timesyncd
      - timedatectl set-ntp false
      - timedatectl set-ntp true
    ssh_authorized_keys: ${jsonencode(var.ssh_authorized_keys)}
  YAML
}

# ── avinya-ms ─────────────────────────────────────────────────────────────────
module "avinya_ms_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "avinya-ms"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "avinya-lsf-ldf-ms"
      quantity      = 3
      cpu_count     = "4"
      memory_size   = "12"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["avinya-lsf-ldf-ms-net/vm-subnet-029", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = var.avinya_ms_cloud_provider_secret

  etcd_s3 = {
    bucket              = "wso2-harvester-backups"
    folder              = "avinya-ms-hv-new"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id
  }
}

# ── ai-agent-management ───────────────────────────────────────────────────────
module "ai_agent_management_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "ai-agent-management"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "wso2-rnd"
      quantity      = 1
      cpu_count     = "4"
      memory_size   = "8"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["wso2-rnd/vm-subnet-004", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigsf599"

  etcd_s3 = {
    bucket              = "wso2-harvester-backups"
    folder              = "ai-agent-management-hv-new"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id
  }
}

# ── avinya-lsf-ldf-prod ───────────────────────────────────────────────────────
module "avinya_lsf_ldf_prod_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "avinya-lsf-ldf-prod"
  kubernetes_version  = "v1.34.5+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "avinya-lsf-ldf-prod"
      quantity      = 1
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["avinya-lsf-ldf-prod-net/vm-subnet-027", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfig4slc4"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = ""
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── avinya-prod ───────────────────────────────────────────────────────────────
module "avinya_prod_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "avinya-prod"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "avinya-lsf-ldf-prod"
      quantity      = 1
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["avinya-lsf-ldf-prod-net/vm-subnet-027", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigmxstg"

  etcd_s3 = {
    bucket              = "wso2-harvester-backups"
    folder              = "avinya-prod-hv-new"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id
  }
}

# ── bc-dev ────────────────────────────────────────────────────────────────────
module "bc_dev_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "bc-dev"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "bc-dev"
      quantity      = 1
      cpu_count     = "16"
      memory_size   = "36"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["bc-nonprod-net/vm-subnet-006", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigvwwzs"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "bc-dev"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── bc-stg ────────────────────────────────────────────────────────────────────
module "bc_stg_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "bc-stg"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "bc-stg"
      quantity      = 1
      cpu_count     = "16"
      memory_size   = "36"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["bc-nonprod-net/vm-subnet-006", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigtwkj2"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "bc-stg"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── choreo-dev-cdp ────────────────────────────────────────────────────────────
module "choreo_dev_cdp_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "choreo-dev-cdp"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "control-plane"
      vm_namespace  = "choreo-cdp"
      quantity      = 3
      cpu_count     = "4"
      memory_size   = "8"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-cdp-net/vm-subnet-014", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = false
    },
    {
      name          = "worker-plane"
      vm_namespace  = "choreo-cdp"
      quantity      = 3
      cpu_count     = "16"
      memory_size   = "64"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-cdp-net/vm-subnet-014", "iaas/storage-network"]
      control_plane = false
      etcd          = false
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigw6kk5"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "choreo-dev-cdp-hv-new"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── choreo-dev-cp ─────────────────────────────────────────────────────────────
module "choreo_dev_cp_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "choreo-dev-cp"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "control-plane"
      vm_namespace  = "choreo-cp"
      quantity      = 3
      cpu_count     = "4"
      memory_size   = "8"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-cp-net/vm-subnet-013", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    },
    {
      name          = "worker-plane"
      vm_namespace  = "choreo-cp"
      quantity      = 6
      cpu_count     = "8"
      memory_size   = "32"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-cp-net/vm-subnet-013", "iaas/storage-network"]
      control_plane = false
      etcd          = false
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfig9p79t"

  etcd_s3 = {
    bucket              = "wso2-harvester-backups"
    folder              = "choreo-dev-cp-hv-new"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id
  }
}

# ── choreo-dev-pdp ────────────────────────────────────────────────────────────
module "choreo_dev_pdp_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "choreo-dev-pdp"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "control-plane"
      vm_namespace  = "choreo-dev-pdp"
      quantity      = 1
      cpu_count     = "4"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-nonprod-pdp-net/vm-subnet-010", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = false
    },
    {
      name          = "worker-plane"
      vm_namespace  = "choreo-dev-pdp"
      quantity      = 3
      cpu_count     = "8"
      memory_size   = "32"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-nonprod-pdp-net/vm-subnet-010", "iaas/storage-network"]
      control_plane = false
      etcd          = false
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigkgfzz"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "choreo-dev-pdp"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── choreo-stg-pdp ────────────────────────────────────────────────────────────
module "choreo_stg_pdp_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "choreo-stg-pdp"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "control-plane"
      vm_namespace  = "choreo-stg-pdp"
      quantity      = 1
      cpu_count     = "4"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-nonprod-pdp-net/vm-subnet-010", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = false
    },
    {
      name          = "worker-plane"
      vm_namespace  = "choreo-stg-pdp"
      quantity      = 3
      cpu_count     = "8"
      memory_size   = "32"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["choreo-nonprod-pdp-net/vm-subnet-010", "iaas/storage-network"]
      control_plane = false
      etcd          = false
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfig9f5m6"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = ""
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── cloud-cp ──────────────────────────────────────────────────────────────────
module "cloud_cp_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "cloud-cp"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "cloud-cp"
      quantity      = 1
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["cloud-cp-net/vm-subnet-011", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigb9p6g"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "cloud-cp"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── cloud-dp-oc-ci ────────────────────────────────────────────────────────────
module "cloud_dp_oc_ci_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "cloud-dp-oc-ci"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "cloud-dp"
      quantity      = 1
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["cloud-dp-net/vm-subnet-012", "cloud-dp-net/vm-subnet-012"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigf8vt8"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "cloud-dp-oc-ci"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── cloud-dp-oc-dp ────────────────────────────────────────────────────────────
module "cloud_dp_oc_dp_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "cloud-dp-oc-dp"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "cloud-dp"
      quantity      = 1
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["cloud-dp-net/vm-subnet-012", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigts7p9"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "cloud-dp-oc-dp"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── cloud-dp-oc-ob ────────────────────────────────────────────────────────────
module "cloud_dp_oc_ob_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "cloud-dp-oc-ob"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "cloud-dp"
      quantity      = 1
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["cloud-dp-net/vm-subnet-012", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfig2csdg"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "cloud-dp-oc-ob"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── cloud-ms ──────────────────────────────────────────────────────────────────
module "cloud_ms_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "cloud-ms"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "pool1"
      vm_namespace  = "cloud-ms"
      quantity      = 3
      cpu_count     = "4"
      memory_size   = "8"
      disk_size     = 30
      image_name    = "default/image-cwl4b"
      networks      = ["cloud-ms-net/vm-subnet-018", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = true
    }
  ]

  manage_rke_config            = false
  user_data                    = local.node_user_data
  cloud_provider_config_secret = "harvesterconfigsdszp"

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "cloud-dp-oc-ci"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}

# ── internal-apps-pdp-nonprod ────────────────────────────────────────────────────────────
module "internal_apps_pdp_nonprod_rke2_cluster" {
  source = "../../../../open-cloud-datacenter/modules/workloads/k8s-cluster"

  cluster_name        = "internal-apps-pdp-nonprod"
  kubernetes_version  = "v1.32.13+rke2r1"
  cloud_credential_id = var.harvester_cloud_credential_id

  machine_pools = [
    {
      name          = "control-plane"
      vm_namespace  = "internal-apps-pdp-nonprod"
      quantity      = 3
      cpu_count     = "4"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-t5965"
      networks      = ["wso2-digital-nonprod-net/vm-subnet-008", "iaas/storage-network"]
      control_plane = true
      etcd          = true
      worker        = false
    },
    {
      name          = "worker-plane"
      vm_namespace  = "internal-apps-pdp-nonprod"
      quantity      = 3
      cpu_count     = "8"
      memory_size   = "32"
      disk_size     = 30
      image_name    = "default/image-t5965"
      networks      = ["wso2-digital-nonprod-net/vm-subnet-008", "iaas/storage-network"]
      control_plane = false
      etcd          = false
      worker        = true
    },
    {
      name          = "build-plane"
      vm_namespace  = "internal-apps-pdp-nonprod"
      quantity      = 3
      cpu_count     = "8"
      memory_size   = "16"
      disk_size     = 30
      image_name    = "default/image-t5965"
      networks      = ["wso2-digital-nonprod-net/vm-subnet-008", "iaas/storage-network"]
      control_plane = false
      etcd          = false
      worker        = true
    }
  ]

  manage_rke_config = true
  user_data         = local.node_user_data

  etcd_s3 = {
    bucket              = "lk-dc-cluster-bkps"
    folder              = "internal-apps-pdp-nonprod"
    region              = "ap-southeast-1"
    cloud_credential_id = var.etcd_s3_credential_id_lk_dc
  }
}
