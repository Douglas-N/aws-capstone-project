# aws-capstone-project
# WordPress Webserver 
## Overview

This project demonstrates the deployment of a **WordPress web server on AWS** using Terraform.  
It includes all necessary AWS resources: **VPC, subnets, security groups, route tables, and an EC2 instance** with WordPress and a local MySQL database.  
The project uses **Terraform Cloud** integrated with GitHub for **automated infrastructure provisioning**.

---

## Features

- VPC with two Availability Zones (AZs)  
- Public and private subnets in each AZ  
- Internet Gateway, route tables, and security groups  
- EC2 instance as WordPress web server  
- Apache, PHP, and MariaDB installed via `user_data`  
- Local MySQL database for WordPress  
- Fully automated deployment via **Terraform Cloud** and GitHub workflow  

---

## Project Structure

```text
aws-capstone-project/
├── .gitignore         # Ignore rules for Terraform files and sensitive data
├── README.md          # Project documentation
├── main.tf            # Providers and Terraform version
├── region.tf          # AWS provider and region configuration
├── vpc.tf             # VPC, subnets, IGW, route tables
├── security_groups.tf # Security groups for EC2 and other resources
├── ec2.tf             # EC2 instance with WordPress setup
├── outputs.tf         # Terraform outputs (e.g., EC2 public IP)
└── variables.tf       # Terraform variables definitions

#Prerequisites

#Terraform CLI >= 1.3.0

#AWS account (sandbox or full account)

#AWS credentials configured as environment variables:

#export AWS_ACCESS_KEY_ID="your_access_key_id"
#export AWS_SECRET_ACCESS_KEY="your_secret_access_key"
#export AWS_SESSION_TOKEN="your_session_token" # if applicable
#export AWS_DEFAULT_REGION="us-west-2"


#GitHub account with repository connected to Terraform Cloud (optional for CI/CD)

#Deployment

#Initialize Terraform:

#terraform init


#Validate configuration:

#terraform validate


#Format Terraform code:

#terraform fmt


#Plan and apply:

#terraform plan
#terraform apply


#Terraform Cloud will automatically run if GitHub integration is enabled.

#Accessing WordPress

#Get the public IP of the EC2 instance:

#Terraform Cloud workspace → Resources → aws_instance.wordpress → public_ip

#Or AWS Console → EC2 → Instances → IPv4 Public IP

#Open in a browser:

#http://<EC2_PUBLIC_IP>/


#Complete WordPress installation using the setup wizard

