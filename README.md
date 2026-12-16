
# AWS Cloud Engineering Capstone

## Overview

Infrastructure as Code project developed during the AWS Cloud Engineering bootcamp.

The project explores automated infrastructure provisioning and server configuration using Terraform, AWS and Bash, with WordPress as a demonstration application.

## Architecture

- AWS Virtual Private Cloud (VPC)
- Two public subnets across two Availability Zones
- Internet Gateway
- Public route table and subnet associations
- EC2 instance
- Security group with restricted inbound HTTP access
- Apache, PHP and local MariaDB database
- Automated server configuration through EC2 user data

## Project Structure

- main.tf — Terraform and provider requirements
- region.tf — AWS region configuration
- vpc.tf — Virtual private network
- subnets.tf — Public subnets
- internet_gateway.tf — Internet connectivity
- route_tables.tf — Network routing
- security_groups.tf — Access restrictions
- ec2.tf — Compute instance and bootstrap script
- .gitignore — Exclusion of local Terraform files

## Technical Objectives

- Infrastructure as Code
- Repeatable infrastructure provisioning
- Automated server configuration
- Network segmentation and routing
- Security group configuration
- Credential management
- Version-controlled infrastructure

## Validation

The Terraform configuration can be inspected locally using:

    terraform init -backend=false
    terraform fmt -check
    terraform validate

Deployment requires an authorised AWS account and appropriate credentials.

## Security and Maintenance Review

The December 2026 review introduced:

- Restricted inbound access
- Removal of unrestricted SSH access
- Runtime generation of database credentials
- IMDSv2 enforcement
- Improved documentation

## Current Status and Limitations

This is an educational cloud infrastructure project, not a production-ready deployment.

The repository defines two public subnets. Private subnets are not currently implemented in the published configuration.

Terraform Cloud and GitHub integration require external workspace configuration and are not independently reproducible from this repository alone.

The revised configuration has not yet been redeployed and tested on AWS.

The original AMI, operating system dependencies and WordPress version require review before a new deployment.

HTTPS, managed databases, automated backups, load balancing and production monitoring are outside the current scope.

## Technologies

AWS, Terraform, HCL, Bash, Linux, EC2, VPC, Git and GitHub.
