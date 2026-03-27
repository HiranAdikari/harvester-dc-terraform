# ── OS Images ─────────────────────────────────────────────────────────────────
# VM disk images available in the default namespace.
# Import: terraform import harvester_image.<name> default/<image-id>
#
# Note: `backend` is set by Harvester post-create and not writable via API;
# ignore_changes prevents a spurious diff on every plan.

resource "harvester_image" "ubuntu_22_04" {
  name         = "image-cwl4b"
  namespace    = "default"
  display_name = "ubuntu-22.04"
  source_type  = "download"
  url          = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"

  lifecycle {
    ignore_changes = [backend]
  }
}

resource "harvester_image" "ubuntu_22_04_latest" {
  name         = "image-hcxjl"
  namespace    = "default"
  display_name = "ubuntu-22-04-latest"
  source_type  = "download"
  url          = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"

  lifecycle {
    ignore_changes = [backend]
  }
}

resource "harvester_image" "ubuntu_24_04" {
  name         = "image-d7x24"
  namespace    = "default"
  display_name = "ubuntu-24-04"
  source_type  = "download"
  url          = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"

  lifecycle {
    ignore_changes = [backend]
  }
}

resource "harvester_image" "ubuntu_24_04_v2" {
  name         = "image-pc5d4"
  namespace    = "default"
  display_name = "ubuntu-24.04"
  source_type  = "download"
  url          = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"

  lifecycle {
    ignore_changes = [backend]
  }
}
