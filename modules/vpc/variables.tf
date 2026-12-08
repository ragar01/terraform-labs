variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the public subnets, one per availability zone."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the private subnets, one per availability zone."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "name_prefix" {
  description = "Prefix used in Name tags, for example dev or prod."
  type        = string
  default     = "terraform-learning"
}

variable "enable_dns_hostnames" {
  description = "Whether the VPC gets DNS hostnames."
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "Whether the VPC gets DNS support."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Extra tags applied to every resource in this module."
  type        = map(string)
  default     = {}
}
