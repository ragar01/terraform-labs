# Terraform Learning Labs

A learning repo built while studying Terraform for network and cloud interviews. This is lab work, not production experience. Nothing here has run in production, and nothing here should be read as production ownership.

## What is inside

- `docker-nginx` - Runs an nginx web server in a Docker container on your own PC. The full Terraform loop: init, plan, apply, change, re-apply, destroy. No cloud account needed.
- `aws-vpc` - Builds a VPC with two public and two private subnets across two availability zones, plus an internet gateway. Plan only. Do not apply without an AWS account of your own.
- `localstack-vpc` - Runs the same VPC module against LocalStack, a fake AWS in Docker on your own PC. Full init, plan, apply, and destroy with no AWS account and no cost. See its README.
- `azure-hub-spoke` - Azure hub and spoke VNets, peering in both directions, route table forcing spoke egress to the hub, and an NSG on the app subnet. Main run is Terraform test with a mock azurerm provider, so no Azure account and no cost. Optional real Azure run is documented with a cost warning. See its README.

## How to run the Docker lab

You need Docker Desktop running and Terraform installed.

```
cd docker-nginx
terraform init
terraform plan
terraform apply
```

Open http://localhost:8080 in a browser and you should see the nginx welcome page. Change the port with a variable, then apply again to see a declarative change:

```
terraform apply -var="host_port=8081"
```

When you are done, tear it all down:

```
terraform destroy
```

The step by step guide is in the drill pack lab notes. The honest line after finishing this lab: I have run Terraform hands-on in labs. I have used init, plan, apply, and destroy with the Docker provider, managed state, and changed a live resource by editing config and re-applying.

## How to use the AWS VPC lab

This one is plan only. You need an AWS account and AWS credentials configured before you even think about applying, and applying will create real resources that cost real money.

```
cd aws-vpc
terraform init
terraform plan
```

Do not run `terraform apply` here unless you have an AWS account, you understand the cost, and you are ready to run `terraform destroy` right after. Never commit AWS credentials, access keys, or tfvars files with secrets. The .gitignore in this repo blocks state files, plan files, and tfvars files for that reason.

## Reusable VPC module and remote state

The flat `aws-vpc` lab is now also a reusable module with real remote state.

- `modules/vpc` - The same VPC design (two public and two private subnets across two availability zones, internet gateway, public route table with a default route to the gateway), packaged as a module with variables for CIDR blocks, name prefix, DNS settings, and tags. Dev and prod both call it.
- `bootstrap` - A one-time, local-state-only config that creates the remote state infrastructure: a versioned, encrypted S3 bucket and a DynamoDB table for locking. Run this first, once.
- `environments/dev` - Calls the VPC module with dev values (10.0.0.0/16) and stores its state in the S3 bucket.
- `environments/prod` - Same module, prod values (10.1.0.0/16), its own state file in the same bucket.

Run order:

```
cd bootstrap
terraform init
terraform plan
terraform apply
```

Copy the bucket name and lock table name from the bootstrap outputs into the backend.tf files under environments/dev and environments/prod, replacing the your-unique-name placeholders. Backend blocks do not accept variables, so those values are literal. Then:

```
cd environments/dev
terraform init
terraform plan
```

Only apply when you are ready to create real AWS resources that cost real money, and run `terraform destroy` right after if you are only practicing.

Why remote state and locking matter: local state lives on one laptop, so a teammate cannot see it, a lost laptop loses it, and two applies at the same time can overwrite each other and corrupt it. Remote state puts one shared copy in a versioned, encrypted S3 bucket, and the DynamoDB table holds a lock while an apply runs so a second apply waits instead of writing over the first.

Interview one-liner: state lives in a versioned, encrypted S3 bucket so the whole team shares one record of what exists, and DynamoDB holds a lock while an apply runs so two applies can never write the same state at once.

Warning: never commit AWS credentials, access keys, or tfvars files with secrets. The .gitignore blocks state files, plan files, and tfvars files. The backend bucket and table names are placeholders until you fill them in after bootstrap; they are not real resources yet.

## What I know, honestly

Python and Ansible automation. Terraform workflow and HCL from hands-on labs. No owned production Terraform or CI/CD workflow yet. That is what this repo is for: closing the gap one lab at a time.
