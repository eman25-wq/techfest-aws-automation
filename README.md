# Tech Fest AWS Automation

## Project Overview
Automated deployment of the university Tech Fest website
using Terraform, Ansible and AWS.

## Architecture
- AWS Region: ap-southeast-2 (Sydney)
- VPC: 10.0.0.0/16
- Public Subnet 1: 10.0.1.0/24
- Public Subnet 2: 10.0.2.0/24
- Two Ubuntu EC2 instances
- Application Load Balancer
- S3 remote Terraform state
- Nginx web server

## Design Decisions
Two public subnets in different availability zones
provide availability and load distribution.

Nginx was selected because it is lightweight and
easy to configure using Ansible.

Ansible automates package installation, website
deployment and service management.

## Security and Cost Management
- SSH restricted to the administrator's public IP.
- HTTP allowed on port 80.
- SSH key-based authentication.
- Encrypted S3 remote state.
- Terraform state locking.
- Private keys excluded from GitHub.
- Small t3.micro EC2 instances.
- Resource tagging for identification.
- Terraform destroy removes unused infrastructure.

## Deployment
1. Configure AWS CLI credentials.
2. Configure the S3 backend and SSH key.
3. Run terraform init.
4. Run terraform validate.
5. Run terraform apply.
6. Update Ansible inventory using Terraform outputs.
7. Run ansible-playbook -i inventory.ini playbook.yml.
8. Open the load balancer URL.

## Testing
- Ansible ping successful on both servers.
- Website accessible through the load balancer.
- Different hostnames confirm load distribution.
- Both load balancer targets healthy.
- Ansible second execution returns changed=0.
- Terraform plan returns no changes.

## Extra Feature
GitHub Actions automatically initializes and validates
Terraform configuration on pushes and pull requests.

## Cleanup
Run terraform destroy from the terraform directory.
Verify resource removal in the AWS console.

