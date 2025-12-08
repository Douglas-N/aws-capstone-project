# aws-capstone-project
AWS Capstone Project with Wordpress as a Webserver and Github Workflow
# AWS Capstone Project – WordPress Webserver ## Overview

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
