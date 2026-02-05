variable "environment" {
  type = string
}

variable "project_name" {
  type = string
}

variable "project_name_short" {
  type = string
}

variable "default_location" {
  type    = string
  default = "francecentral"
}

variable "default_location_short_name" {
  type    = string
  default = "frc"
}

variable "sweden_location" {
  type    = string
  default = "swedencentral"
}

variable "sweden_location_short_name" {
  type    = string
  default = "swc"
}

variable "backend_services_CIDR_whitelist" {
  type = list(object({ name = string, ip = string }))
}

# App related variables
variable "app_oauth_client_id" {
  type = string
}

variable "app_service_plan_sku" {
  type = string
}

variable "docker_image_name" {
  type = string
}

# OpenAI related variables
variable "is_local_auth_enable" {
  type        = bool
  description = "Set to false to allow RBAC only for openai backend use"
}

# Network related variables 
variable "address_space_subnet_main" {
  type = string
}

variable "address_space_subnet_webapp" {
  type = string
}

# Front Door related variables 
variable "prefix_custom_domain_name_fd" {
  type = string
}
variable "suffix_custom_domain_fd" {
  type = string
}

# Container Registry related variables 
variable "allowed_ip_ranges_for_acr_build" {
  type = list(string)
}

# variable "app_registration_acr_object_id" {
#   type = string
# }
