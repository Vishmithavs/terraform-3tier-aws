AWS Three-Tier Architecture using Terraform

Project Overview

This project provisions a three-tier architecture on AWS using Terraform (Infrastructure as Code).

AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Amazon EC2
- Application Load Balancer
- Auto Scaling Group
- Amazon RDS MySQL
- RDS Read Replica

Architecture

1. Web Tier: Two EC2 instances managed by an Auto Scaling Group.
2. Application Tier: A Python-based application server in a private subnet.
3. Database Tier: Amazon RDS MySQL with a Read Replica in private subnets.
4. Load Balancing: Application Load Balancer distributes incoming traffic.

Tools

- Terraform
- AWS CLI
- Git
- GitHub
- Visual Studio Code

Deployment Steps

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

Project Status

Infrastructure configuration completed and pushed to GitHub. Application-to-database integration and deployment testing are pending.

Author

Vishmitha VS