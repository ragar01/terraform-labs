Azure hub-spoke Terraform lab, 30 to 40 minutes, Windows PC, no Azure account needed for the main run, no cost

What this lab is
You will build an Azure hub-spoke network in Terraform: a hub VNet, a spoke VNet, peering in both directions, a route table forcing spoke egress toward the hub, and a network security group on the spoke app subnet.
The main run uses Terraform test with a mock azurerm provider. That means Terraform runs a real plan and a mock apply on your PC, with fake Azure values, and never talks to Azure. No login, no subscription, no bill.
There is an optional real Azure run at the end, only if you later get a subscription you control. Read the cost warning there first.

Why Azure, and why hub-spoke
This maps to the Azure work you already know: VNets, subnets, peering, route tables, NSGs, and where an ExpressRoute gateway would sit. The lab creates a GatewaySubnet in the hub, which is the special subnet name Azure requires for a VPN or ExpressRoute gateway. It does not create a gateway, because a gateway costs money and is not needed to learn the Terraform.

What you need before you start
Terraform 1.7 or newer, because mock providers in terraform test need 1.7 or newer.
PowerShell.
This folder, azure-hub-spoke, from the terraform-labs repo.

Step 0. Check Terraform, 1 minute
Open PowerShell in this folder and run this command.
terraform version
What it proves. Terraform prints its version. If it is older than 1.7, update it first, or the mock test will not run.

Step 1. Init, 3 minutes
Run this command.
terraform init -backend=false
What it proves. Terraform downloads the azurerm provider plugin, version 4.x, and sets up the working directory. The -backend=false flag means no remote state is configured for this lab run. Nothing talks to Azure yet.

Step 2. Validate, 2 minutes
Run these two commands.
terraform fmt -check
terraform validate
What it proves. Fmt checks formatting. Validate checks syntax, references, and provider schema. Validate does not need Azure credentials, and it does not prove the design is right. It only proves the config can run.

Step 3. Test with the mock provider, 5 minutes
Run this command.
terraform test
What it proves. Terraform reads tests/hub_spoke.tftest.hcl. The mock_provider line replaces the real azurerm provider, so no Azure login is needed. The first run does a plan and checks the hub CIDR, spoke CIDR, app subnet CIDR, and both peerings. The second run does a mock apply and checks the output names. You should see Success, 2 passed, 0 failed.
Run it again with more detail if you want to see the plan.
terraform test -verbose
Read the plan in the verbose output. Count the resources: 1 resource group, 2 VNets, 4 subnets, 2 peerings, 1 route table, 1 route table association, 1 NSG, 1 NSG association. That count is a good interview check.

Step 4. Read the config, 10 minutes
Open main.tf and read it top to bottom.
The terraform block pins Terraform 1.7 or newer and azurerm 4.x.
The provider block has features, which azurerm requires even when empty, and subscription_id, which azurerm 4.x requires for a real plan or apply. In this lab the subscription ID is a placeholder with all zeros, used only by the mock.
The resource group is the container everything else lives in. Deleting the resource group deletes the lab, which is why labs belong in their own resource group.
The hub VNet is 10.10.0.0/16, with a shared subnet and a GatewaySubnet.
The spoke VNet is 10.20.0.0/16, with app and data subnets.
Peering is created twice, hub to spoke and spoke to hub. Say that out loud. In Azure, one direction alone does not connect the networks, and peering is not transitive, so spoke to spoke traffic needs the hub or another design.
The route table sends spoke default traffic, 0.0.0.0/0, to a virtual appliance at 10.10.1.4 in the hub. That address is a placeholder for a firewall. This lab does not create a firewall.
The NSG allows HTTPS, port 443, into the spoke app subnet from the hub CIDR only.

Step 5. Change one thing and watch the test catch it, 5 minutes
Open variables.tf and change the spoke app subnet default from 10.20.1.0/24 to 10.20.3.0/24. Save the file.
Run this command.
terraform test
What it proves. The plan run should now fail, because the test still expects 10.20.1.0/24. That is the point. The test encodes the design you intended, so a quiet CIDR change cannot slip through.
Now change the test expectation in tests/hub_spoke.tftest.hcl to 10.20.3.0/24, save, and run terraform test again. It should pass.
Change both files back to 10.20.1.0/24 when you are done, and run terraform test one last time to leave the lab clean.
This is the Azure version of the port change in the Docker lab: edit config, see the diff, update the expected result, re-run.

Step 6. Optional real Azure run, only with your own subscription
Do not do this step unless you have an Azure subscription you control and you understand the bill.
The resources in this lab, VNets, subnets, peering, route table, and NSG, are generally not the expensive parts. A VPN gateway, ExpressRoute gateway, or Azure Firewall would cost real money, and this lab does not create any of those. Still, check your subscription pricing and set a budget alert before you apply anything real.
Log in with the Azure CLI, set your subscription, then plan before you apply.
az login
az account set --subscription YOUR-SUBSCRIPTION-ID
terraform init
terraform plan -var="subscription_id=YOUR-SUBSCRIPTION-ID"
Read the plan. If it shows anything you did not expect, stop. Only then apply, check the resource group in the Azure portal, and destroy the same day.
terraform apply -var="subscription_id=YOUR-SUBSCRIPTION-ID"
terraform destroy -var="subscription_id=YOUR-SUBSCRIPTION-ID"
Never commit credentials, and never put a real subscription ID in a public repo if you would rather keep it private. Pass it as a variable or set ARM_SUBSCRIPTION_ID in your shell.

What you can say in interviews after this lab
Say this line, and only this line. I built an Azure hub-spoke VNet in Terraform, hub and spoke VNets, peering in both directions, a route table forcing spoke egress to the hub, and an NSG on the app subnet, and I tested it with Terraform test and a mock azurerm provider so it runs with no account and no cost. I have not owned production Terraform yet.
Do not say you deployed this to production Azure, and do not say you built an ExpressRoute gateway in Terraform. You created the GatewaySubnet where one would go. Your real ExpressRoute experience is the AT&T work, and that is a separate, stronger story.

How this maps to the AWS lab
AWS VPC and Azure VNet are the same idea with different names. AWS subnets live in availability zones, Azure subnets live in a VNet in one region. AWS route tables attach to subnets, Azure route tables attach to subnets too. The big Azure gotchas are peering in both directions, peering not being transitive, and the special subnet names GatewaySubnet and AzureFirewallSubnet.

If something goes wrong
Terraform test says mock_provider is not supported. Your Terraform is older than 1.7. Update Terraform and run init again.
Init is slow. The first init downloads the azurerm provider, which is large. Later runs reuse it.
Validate passes but test fails. Read the assertion message. It tells you which CIDR or name drifted from the test.
Real plan fails on subscription_id. That is expected with the placeholder. Set a real subscription ID as a variable or ARM_SUBSCRIPTION_ID, and only for a subscription you control.

Time check
Step 0, 1 minute. Step 1, 3 minutes. Step 2, 2 minutes. Step 3, 5 minutes. Step 4, 10 minutes. Step 5, 5 minutes. Total, about 26 minutes, plus reading time. The optional real Azure run is extra.
