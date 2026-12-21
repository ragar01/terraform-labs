variable "subscription_id" {
  description = "Azure subscription ID for a real plan or apply. Placeholder only for the mock test."
  type        = string
  default     = "00000000-0000-0000-0000-000000000000"
}

variable "location" {
  description = "Azure region for the lab resource group."
  type        = string
  default     = "southcentralus"
}

variable "name_prefix" {
  description = "Prefix used in resource names."
  type        = string
  default     = "lab"
}

variable "hub_cidr" {
  description = "Address space for the hub VNet."
  type        = string
  default     = "10.10.0.0/16"
}

variable "hub_shared_subnet_cidr" {
  description = "Shared services subnet in the hub."
  type        = string
  default     = "10.10.1.0/24"
}

variable "hub_gateway_subnet_cidr" {
  description = "GatewaySubnet in the hub, for a future VPN or ExpressRoute gateway."
  type        = string
  default     = "10.10.2.0/24"
}

variable "spoke_cidr" {
  description = "Address space for the spoke VNet."
  type        = string
  default     = "10.20.0.0/16"
}

variable "spoke_app_subnet_cidr" {
  description = "App subnet in the spoke."
  type        = string
  default     = "10.20.1.0/24"
}

variable "spoke_data_subnet_cidr" {
  description = "Data subnet in the spoke."
  type        = string
  default     = "10.20.2.0/24"
}

variable "hub_appliance_ip" {
  description = "Placeholder firewall or appliance IP in the hub that spoke egress points to."
  type        = string
  default     = "10.10.1.4"
}

variable "tags" {
  description = "Tags applied to resources that support tags."
  type        = map(string)
  default = {
    Environment = "lab"
    Purpose     = "terraform-learning"
  }
}
