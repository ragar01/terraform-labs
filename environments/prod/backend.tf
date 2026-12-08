# Remote state. The bucket and DynamoDB table must already exist before
# you run terraform init here. Create them first with the bootstrap
# config, then fill in the bucket and table names below.
# Backend blocks do not accept variables, so these are literal values.
# Replace the your-unique-name placeholders with your real names.
# Newer Terraform versions also support native S3 locking with
# use_lockfile = true instead of a DynamoDB table. DynamoDB locking is
# the classic pattern interviewers still ask about.

terraform {
  backend "s3" {
    bucket         = "your-unique-name-terraform-state"
    key            = "terraform-labs/prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "your-unique-name-terraform-locks"
    encrypt        = true
  }
}
