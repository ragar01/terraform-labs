output "state_bucket_name" {
  description = "Name of the S3 bucket holding Terraform state. Copy this into the backend.tf files."
  value       = aws_s3_bucket.terraform_state.id
}

output "lock_table_name" {
  description = "Name of the DynamoDB table used for state locking. Copy this into the backend.tf files."
  value       = aws_dynamodb_table.terraform_locks.name
}

output "aws_region" {
  description = "Region the state bucket and lock table live in."
  value       = var.aws_region
}
