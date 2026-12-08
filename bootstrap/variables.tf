variable "aws_region" {
  description = "AWS region for the state bucket and lock table."
  type        = string
  default     = "us-east-1"
}

variable "state_bucket_name" {
  description = "Name of the S3 bucket that will hold Terraform state. REPLACE THE DEFAULT: S3 bucket names are globally unique, so pick your own name."
  type        = string
  default     = "your-unique-name-terraform-state"
}

variable "lock_table_name" {
  description = "Name of the DynamoDB table used for state locking. REPLACE THE DEFAULT with your own name."
  type        = string
  default     = "your-unique-name-terraform-locks"
}

variable "tags" {
  description = "Extra tags applied to the state bucket and lock table."
  type        = map(string)
  default     = {}
}
