terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.67.0"
    }

    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region     = "us-east-1"
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
}

module "networking" {
  source      = "./modules/networking"
  domain      = var.domain
}

module "compute" {
  source           = "./modules/compute"
  depends_on       = [module.networking]
  
  domain           = var.domain
  ssh_user         = var.ssh_user
  private_key_path = var.private_key_path

  subnet           = module.networking.subnet
  sg_ssh           = module.networking.sg_ssh
  sg_wireguard     = module.networking.sg_wireguard
  sg_egress        = module.networking.sg_egress
}

resource "local_file" "ansible_inventory" {
  content  = module.compute.ansible_inventory
  filename = "${path.module}/inventory.yaml"
  file_permission = "0600"
}

resource "null_resource" "ansible_provision" {
  depends_on = [local_file.ansible_inventory]
  count = var.playbook_path == "" ? 0 : 1

  provisioner "local-exec" {
    command = <<-EOC
      sleep 10 &&
      ANSIBLE_HOST_KEY_CHECKING=False \
      setsid ansible-playbook -i ${local_file.ansible_inventory.filename} ${path.module}/../ansible/playbook.yaml < /dev/tty > /dev/tty 2>&1 &
    EOC
  }
}
