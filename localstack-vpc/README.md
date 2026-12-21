# LocalStack VPC lab

Run the same VPC from `modules/vpc` against a fake AWS on your own PC. No AWS account, no cost, no real resources. This is a mock, not real AWS.

## What it is

LocalStack runs in Docker and pretends to be AWS on http://localhost:4566. Terraform points the AWS provider at LocalStack instead of real AWS, with fake credentials `test` / `test` and the skip checks turned on so the provider does not try to validate against real AWS.

The VPC, subnets, internet gateway, and route table are the same design as `aws-vpc` and `environments/dev`, reused through `modules/vpc`.

## How to run it

Start LocalStack first, in PowerShell:

docker run --rm -d --name localstack -p 4566:4566 localstack/localstack

Wait about 30 seconds, then check it answers:

curl http://localhost:4566/_localstack/health

Then run Terraform from this folder:

cd localstack-vpc
terraform init
terraform plan
terraform apply

You should see 1 VPC, 4 subnets, 1 internet gateway, 1 route table, and 2 route table associations created, all in LocalStack.

Prove it with the AWS CLI against LocalStack, if you have it:

aws --endpoint-url=http://localhost:4566 ec2 describe-vpcs

When you are done:

terraform destroy
docker stop localstack

## What to say in interviews

I ran the same VPC module against LocalStack, a local mock AWS, so I could do a full apply and destroy with no account and no cost. I know it is a mock, not real AWS networking, and the packet-level behaviour is simulated.

## If it fails

LocalStack not ready yet: wait longer after docker run, then run the health check again before terraform apply.

Availability zones lookup fails: LocalStack usually returns us-east-1a and us-east-1b. If it does not, tell Jefe and we will hardcode the AZ list in the module for the local run.

Do not copy the test credentials into a real AWS config. They only work against LocalStack.
