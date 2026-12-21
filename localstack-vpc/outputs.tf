output "vpc_id" {
  description = "ID of the VPC in LocalStack."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the two public subnets."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the two private subnets."
  value       = module.vpc.private_subnet_ids
}

output "internet_gateway_id" {
  description = "ID of the internet gateway attached to the VPC."
  value       = module.vpc.internet_gateway_id
}
