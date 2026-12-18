# No More Manual Infrastructure: Let's Terraform!
**Hands-On Lab — HashiCorp User Group Islamabad**

Deploy an Nginx web application on an AWS EC2 instance using declarative HashiCorp Configuration Language (HCL).

## Project Structure
- `providers.tf` — Configures Terraform and the AWS provider (`hashicorp/aws`).
- `variables.tf` — Defines customizable inputs (`aws_region`, `instance_type`, `project_name`).
- `security.tf` — Creates an AWS Security Group allowing inbound HTTP (port 80) and all outbound traffic.
- `main.tf` — Looks up the latest Ubuntu 22.04 LTS AMI dynamically and provisions an EC2 instance bootstrapped with Nginx.
- `outputs.tf` — Prints the EC2 instance ID, public IP, and clickable `app_url`.
- `.gitignore` — Prevents `.terraform/` plugins and `.tfstate` files from being committed to Git.

## Prerequisites
1. [Terraform CLI](https://developer.hashicorp.com/terraform/install) (`>= 1.5.0`)
2. [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configured via `aws configure` (with EC2 and VPC permissions)

## Step-by-Step Commands

```bash
# 1. Initialize working directory and download the AWS provider
terraform init

# 2. Format and validate HCL syntax
terraform fmt
terraform validate

# 3. Preview the execution plan
terraform plan

# 4. Provision the infrastructure on AWS
terraform apply

# 5. Open the printed app_url in your browser (allow ~45s for Nginx install)

# 6. Tear down everything to avoid AWS charges
terraform destroy
```
