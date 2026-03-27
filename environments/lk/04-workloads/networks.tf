# ── VlanConfigs ───────────────────────────────────────────────────────────────
# Cluster-level VLAN uplink configurations.
# Import: terraform import harvester_vlanconfig.<name> <name>

resource "harvester_vlanconfig" "vm_net_cfg" {
  name                 = "vm-net-cfg"
  cluster_network_name = "vm-network"

  uplink {
    nics        = ["eno12409np1"]
    bond_miimon = -1
  }

  lifecycle {
    ignore_changes = [description, labels]
  }
}

resource "harvester_vlanconfig" "strg_net_cfg" {
  name                 = "strg-net-cfg"
  cluster_network_name = "strg-network"

  uplink {
    nics        = ["eno12419np2"]
    bond_miimon = -1
  }

  lifecycle {
    ignore_changes = [description, labels]
  }
}

# ── VM Networks (NADs) ────────────────────────────────────────────────────────
# Network Attachment Definitions backed by vm-network (vlan cluster network).
# Import: terraform import harvester_network.<name> <namespace>/<name>

resource "harvester_network" "iaas_net_vm_subnet_001" {
  name                 = "vm-subnet-001"
  namespace            = "iaas-net"
  vlan_id              = 601
  cluster_network_name = "vm-network"
  route_mode           = "manual"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "wso2_rnd_vm_subnet_004" {
  name                 = "vm-subnet-004"
  namespace            = "wso2-rnd"
  vlan_id              = 604
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "bc_nonprod_net_vm_subnet_006" {
  name                 = "vm-subnet-006"
  namespace            = "bc-nonprod-net"
  vlan_id              = 606
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "choreo_nonprod_pdp_net_vm_subnet_010" {
  name                 = "vm-subnet-010"
  namespace            = "choreo-nonprod-pdp-net"
  vlan_id              = 610
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "cloud_cp_net_vm_subnet_011" {
  name                 = "vm-subnet-011"
  namespace            = "cloud-cp-net"
  vlan_id              = 611
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "cloud_dp_net_vm_subnet_012" {
  name                 = "vm-subnet-012"
  namespace            = "cloud-dp-net"
  vlan_id              = 612
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "choreo_cp_net_vm_subnet_013" {
  name                 = "vm-subnet-013"
  namespace            = "choreo-cp-net"
  vlan_id              = 613
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "choreo_cdp_net_vm_subnet_014" {
  name                 = "vm-subnet-014"
  namespace            = "choreo-cdp-net"
  vlan_id              = 614
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "cloud_ms_net_vm_subnet_018" {
  name                 = "vm-subnet-018"
  namespace            = "cloud-ms-net"
  vlan_id              = 618
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "avinya_lsf_ldf_prod_net_vm_subnet_027" {
  name                 = "vm-subnet-027"
  namespace            = "avinya-lsf-ldf-prod-net"
  vlan_id              = 627
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "avinya_lsf_ldf_db_net_vm_subnet_028" {
  name                 = "vm-subnet-028"
  namespace            = "avinya-lsf-ldf-db-net"
  vlan_id              = 628
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

resource "harvester_network" "avinya_lsf_ldf_ms_net_vm_subnet_029" {
  name                 = "vm-subnet-029"
  namespace            = "avinya-lsf-ldf-ms-net"
  vlan_id              = 629
  cluster_network_name = "vm-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [labels]
  }
}

# ── Storage Network ───────────────────────────────────────────────────────────
# Shared storage overlay network used as the second NIC on every node VM.

resource "harvester_network" "iaas_storage_network" {
  name                 = "storage-network"
  namespace            = "iaas"
  vlan_id              = 698
  cluster_network_name = "strg-network"
  route_mode           = "auto"

  lifecycle {
    ignore_changes = [description, labels]
  }
}
