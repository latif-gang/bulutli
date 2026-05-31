# AWS Infrastructure Deployment with Terraform & Ansible

This project demonstrates Infrastructure as Code (IaC) implementation for deploying a web server on AWS EC2 using Terraform and Ansible.

## 📋 Project Overview

The project automates the complete setup of a web server infrastructure on AWS EU-North-1 (Stockholm) region with the following components:

- **AWS Infrastructure**: EC2 instance, Security Group, and Elastic IP
- **Web Server**: Nginx with optimized configuration
- **Configuration Management**: Ansible playbooks for automated deployment
- **Templating**: Jinja2 templates for dynamic content

## 🏗️ Project Structure

```
myproject/
├── terraform/                      # Infrastructure as Code
│   ├── main.tf                    # AWS resources definitions
│   └── outputs.tf                 # Terraform outputs (IP, Instance ID)
│
└── ansible/                        # Configuration Management
    ├── inventory.ini              # Ansible inventory hosts
    ├── playbook.yml               # Main playbook
    └── roles/
        └── nginx/                 # Nginx role
            ├── tasks/
            │   └── main.yml       # Installation and configuration tasks
            ├── templates/
            │   └── index.html.j2  # Web page template (Uzbek)
            └── files/
                └── nginx.conf     # Nginx server configuration
```

## 🔧 Prerequisites

Before deploying, ensure you have:

- **Terraform** (>= 1.0)
- **Ansible** (>= 2.9)
- **AWS Account** with appropriate credentials
- **AWS CLI** configured with your credentials

### Installation

```bash
# Install Terraform
wget https://releases.hashicorp.com/terraform/1.5.0/terraform_1.5.0_linux_amd64.zip
unzip terraform_1.5.0_linux_amd64.zip

# Install Ansible
pip install ansible

# Configure AWS credentials
aws configure
```

## 🚀 Getting Started

### Step 1: Deploy Infrastructure with Terraform

```bash
cd terraform
terraform init          # Initialize Terraform
terraform plan          # Review planned changes
terraform apply         # Deploy AWS resources
```

**Output Example:**
```
public_ip = "52.173.xxx.xxx"
instance_id = "i-0c1ac8a41498c1a9c"
```

### Step 2: Configure Server with Ansible

```bash
cd ../ansible

# Update inventory with your instance IP
nano inventory.ini

# Run playbook
ansible-playbook -i inventory.ini playbook.yml
```

## 📦 AWS Resources

### Security Group
- **Name**: web-server-sg
- **Ingress Rules**:
  - HTTP (80) - Open to 0.0.0.0/0
  - HTTPS (443) - Open to 0.0.0.0/0
  - SSH (22) - Open to 0.0.0.0/0
- **Egress**: All traffic allowed

### EC2 Instance
- **Type**: t3.micro (Free tier eligible)
- **AMI**: Ubuntu 22.04 LTS
- **Region**: eu-north-1 (Stockholm)
- **Elastic IP**: Associated for static public IP

### Nginx Configuration
- **Ports**: 80 (HTTP), IPv4 and IPv6
- **Root**: /var/www/html
- **Caching**: 30-day cache for assets
- **Compression**: Gzip enabled

## 🎨 Features

✅ **Infrastructure as Code** - Reproducible deployments  
✅ **Security Groups** - Automatic network security  
✅ **Elastic IP** - Static public IP address  
✅ **Configuration Management** - Automated Ansible provisioning  
✅ **Templating** - Dynamic content with Jinja2  
✅ **Caching** - Optimized asset delivery  
✅ **Gzip Compression** - Reduced bandwidth usage  

## 📊 Deployment Variables

### Terraform Variables
- `region`: AWS region (default: eu-north-1)
- `instance_type`: EC2 instance type (default: t3.micro)
- `ami`: AMI ID for Ubuntu 22.04

### Ansible Variables
- `ansible_host`: Target host IP
- `ansible_date_time.date`: Deployment timestamp

## 🔐 Security Best Practices

> ⚠️ **Warning**: Current configuration allows SSH from 0.0.0.0/0. For production:
> - Restrict SSH to specific IP addresses
> - Use security groups with specific CIDR blocks
> - Use AWS Systems Manager Session Manager

## 🛠️ Troubleshooting

### Terraform Issues
```bash
# Check syntax
terraform validate

# Debug output
terraform plan -var-file=vars.tfvars

# Cleanup
terraform destroy
```

### Ansible Issues
```bash
# Test connectivity
ansible all -i inventory.ini -m ping

# Verbose output
ansible-playbook -i inventory.ini playbook.yml -v

# Check specific host
ansible-inventory -i inventory.ini --list
```

## 📝 Cost Estimation

**AWS EC2 Free Tier** (12 months):
- 750 hours/month t3.micro instance
- Elastic IP: Free while associated

**Post Free Tier**:
- t3.micro: ~$0.01/hour (~$7-8/month)
- Elastic IP: ~$3.50/month (if not in use)

## 🔄 Update & Maintenance

### Updating Nginx Configuration
```bash
# Modify nginx.conf file
cd ansible/roles/nginx/files/
nano nginx.conf

# Re-run playbook
ansible-playbook -i inventory.ini playbook.yml --tags nginx
```

### Scaling Infrastructure
```bash
# Modify Terraform variables
cd terraform/
nano main.tf  # Change instance_type or other parameters
terraform apply
```

## 📚 Documentation

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest)
- [Ansible Documentation](https://docs.ansible.com/)
- [Nginx Documentation](https://nginx.org/en/docs/)

## 👨‍💼 Author

Project maintained and authored by Muratov Latifbek.

All files in this repository (the `gangster` folder contents) are credited to Muratov Latifbek.

## 📄 License

MIT License - See LICENSE file for details

## 🤝 Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Commit changes
4. Push to branch
5. Create Pull Request

---

**Last Updated**: April 11, 2026
