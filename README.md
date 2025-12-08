# aws-capstone-project
AWS Capstone Project with Wordpress as a Webserver and Github Workflow

Overview

This project demonstrates the deployment of a WordPress web server on AWS using Terraform.
It includes the creation of all necessary AWS resources such as VPC, subnets, security groups, route tables, and an EC2 instance configured with WordPress and a local MySQL database.
The project leverages Terraform Cloud integrated with GitHub for automated infrastructure provisioning.

Features

Create a VPC with two Availability Zones (AZs)

Create public and private subnets in each AZ

Deploy Internet Gateway, route tables, and security groups

Launch an EC2 instance as WordPress web server

Install Apache, PHP, and MariaDB on EC2 via user_data

Configure local MySQL database for WordPress

Fully automated deployment via Terraform Cloud and GitHub workflow

Project Structure

aws-capstone-project/
├── .gitignore         # Git ignore rules for Terraform files and sensitive data
├── README.md          # Project documentation
├── main.tf            # Terraform configuration: required providers and Terraform version
├── region.tf          # AWS provider and region configuration
├── vpc.tf             # VPC, subnets, route tables, and Internet Gateway
├── security_groups.tf # Security Groups for EC2 and other resources
├── ec2.tf             # EC2 instance creation with WordPress setup (user_data)
├── outputs.tf         # Terraform outputs (e.g., public IP of EC2)
└── variables.tf       # Terraform variables definitions


Prerequisites

Terraform CLI >= 1.3.0

AWS account (sandbox or full account)

AWS credentials configured as environment variables:

export AWS_ACCESS_KEY_ID="your_access_key_id"
export AWS_SECRET_ACCESS_KEY="your_secret_access_key"
export AWS_SESSION_TOKEN="your_session_token" # if applicable
export AWS_DEFAULT_REGION="us-west-2"


GitHub account and repository connected to Terraform Cloud (optional for CI/CD)

Deployment
1. Initialize Terraform
terraform init

2. Validate Configuration
terraform validate

3. Format Terraform Code
terraform fmt

4. Plan and Apply
terraform plan
terraform apply


Terraform Cloud will automatically run if GitHub integration is enabled.

Accessing WordPress

After deployment, obtain the public IP of the EC2 instance:

From Terraform Cloud workspace → Resources → aws_instance.wordpress → public_ip

Or via AWS Console → EC2 → Instances → IPv4 Public IP

Open a web browser and navigate to:

http://<EC2_PUBLIC_IP>/


Complete the WordPress installation using the setup wizard.

Notes

All sensitive information (AWS keys, passwords) should be managed via Terraform Cloud Environment Variables or .tfvars files excluded by .gitignore.

Ensure the security group allows HTTP (80) and SSH (22) access.

AMI is Amazon Linux 2 for us-west-2. Update if deploying in a different region.

License

This project is for educational purposes and does not include a license
