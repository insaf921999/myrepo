terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.27.0"
    }
  }

  backend "azurerm" {
    key = "dev.cxologs.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

locals {
  env = "dev"
}

module "main" {
  source = "../"

  environment        = local.env
  project_name       = "${local.env}-cxologs"
  project_name_short = "${local.env}cxologs"

  app_service_plan_sku = "B3"
  app_oauth_client_id  = ""
  backend_services_CIDR_whitelist = []

  is_local_auth_enable = true
  
  # VNET Address Space Configuration
  # Assuming that there is a subnet for private endpoint for the storage account in 10.199.248.24/29
  
  
  # The vnet_address_space is 10.199.248.0/27 in francecentral
  
  

  address_space_subnet_main   = ""
  address_space_subnet_webapp = ""

  prefix_custom_domain_name_fd = "cxologs-dev"
  suffix_custom_domain_fd      = "ai.clubmed.com"

  allowed_ip_ranges_for_acr_build = []

  docker_image_name = "app-cxologs:${local.env}"

  # app_registration_acr_object_id = ""
}
