variable "resource_group_name" {
  type        = string
  description = "Name of the resource group that contains the DNS zones."
  default     = "core-infra-intsvc-rg"
}

variable "env" {
  default = "demo"
}

variable "product" {
  type        = string
  description = "Name of the product. This is used in tags"
}

variable "builtFrom" {
  type        = string
  description = "Name of the deployment pipeline. This is used in tags"
}

variable "sps_platform_demo_subscription_id" {
  type        = string
  description = "Subscription ID of DTS-SPS-DEMO, where demo's own copy of the sit.nl.cjscp.org.uk split-horizon zone lives"
  default     = "058bf954-ac1f-462b-bca4-42a30314bd74"
}

variable "sps_platform_demo_resource_group_name" {
  type        = string
  description = "Resource group in DTS-SPS-DEMO that holds demo's own copy of the sit.nl.cjscp.org.uk split-horizon zone"
  default     = "rg-sps-platform-demo"
}
