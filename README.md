# Terraform Learning Labs

A learning repo built while studying Terraform for network and cloud interviews. This is lab work, not production experience. Nothing here has run in production, and nothing here should be read as production ownership.

## What is inside

- `docker-nginx` - Runs an nginx web server in a Docker container on your own PC. The full Terraform loop: init, plan, apply, change, re-apply, destroy. No cloud account needed.
- `aws-vpc` - Builds a VPC with two public and two private subnets across two availability zones, plus an internet gateway. Plan only. Do not apply without an AWS account of your own.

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

## What I know, honestly

Python and Ansible automation. Terraform workflow and HCL from hands-on labs. No owned production Terraform or CI/CD workflow yet. That is what this repo is for: closing the gap one lab at a time.
