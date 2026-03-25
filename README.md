# Static Website on AWS EC2

## Architecture
- Custom VPC (10.0.0.0/16)
- Public Subnet (10.0.1.0/24)
- Internet Gateway
- EC2 t2.micro Ubuntu 22.04
- nginx web server
- Security Group (ports 22, 80, 443)

## Deployment Steps
1. Create VPC and subnets
2. Attach Internet Gateway
3. Configure Route Tables
4. Launch EC2 with Security Group
5. Install nginx
6. Deploy website using SCP
7. Run deploy.sh for automated deployment

## Tools Used
AWS EC2, VPC, Security Groups, nginx, Linux, SCP, Shell Script
