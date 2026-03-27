# Ubuntu 22.04 image used by the Rancher server VM.
# Provisioned manually; imported into Terraform state.
# Import: terraform import harvester_image.ubuntu_focal default/image-cwl4b
resource "harvester_image" "ubuntu_focal" {
  name         = "image-cwl4b"
  namespace    = "default"
  display_name = "ubuntu-22.04"
  source_type  = "download"
  backend      = "backingimage"
  url          = var.image_url
}

# Rancher server VM — brownfield: all resources provisioned manually and imported.
# VM import: terraform import module.rancher_bootstrap.harvester_virtualmachine.rancher_server[0] iaas/rancher-cluster-node-01
module "rancher_bootstrap" {
  source = "../../../../open-cloud-datacenter/modules/bootstrap"

  # VM identity — must match the existing imported VM
  vm_name             = "rancher-cluster-node-01"
  harvester_namespace = "iaas"
  ubuntu_image_id     = harvester_image.ubuntu_focal.id
  rancher_hostname    = var.rancher_hostname

  # Hardware (matches the production VM spec)
  vm_cpu              = 4
  vm_memory           = "16Gi"
  vm_disk_name        = "disk-0"
  vm_disk_size        = "60Gi"
  vm_disk_auto_delete = false
  enable_usb_tablet   = true

  # Network: bridge to VLAN (production uses direct bridge, not masquerade NAT)
  network_type           = "bridge"
  network_interface_name = "default"
  network_name           = "iaas-net/vm-subnet-001"
  network_mac_address    = "9a:ff:49:25:cc:65"

  # SSH: attach existing personal key; do not generate a new one
  create_ssh_key = false
  ssh_key_ids    = ["default/madawa"]

  # Cloud-init: reference the existing secret; do not re-render the template
  create_cloudinit_secret        = false
  existing_cloudinit_secret_name = "rancher-cluster-node-01-pkmvr"

  # No LoadBalancer — Rancher is directly reachable via the bridge IP
  create_lb         = false
  static_rancher_ip = var.rancher_lb_ip
}
