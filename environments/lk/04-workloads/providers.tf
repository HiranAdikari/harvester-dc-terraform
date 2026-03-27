# Pull admin token + Rancher URL from bootstrap state
data "terraform_remote_state" "bootstrap" {
  backend = "local"
  config = {
    path = "../00-bootstrap/terraform.tfstate"
  }
}

provider "rancher2" {
  api_url   = data.terraform_remote_state.bootstrap.outputs.rancher_url
  token_key = data.terraform_remote_state.bootstrap.outputs.admin_token
  insecure  = false
}

provider "harvester" {
  kubeconfig = var.harvester_kubeconfig_path
}
