# Deployment Guide

Complete step-by-step guide for deploying AWS infrastructure and web server.

## Quick Start (5 minutes)

### 1. Clone Repository
```bash
git clone https://github.com/YOUR_USERNAME/myproject.git
cd myproject
```

### 2. AWS Credentials Setup
```bash
aws configure
# Enter:
# AWS Access Key ID: [your-access-key]
# AWS Secret Access Key: [your-secret-key]
# Default region name: eu-north-1
# Default output format: json
```

### 3. Deploy Infrastructure
```bash
cd terraform
terraform init
terraform apply
```

Output will show:
```
Outputs:
public_ip = "52.xxx.xxx.xxx"
instance_id = "i-0c1ac8a41498c1a9c"
```

### 4. Configure Server
```bash
cd ../ansible
# Edit inventory.ini with your public IP
nano inventory.ini
```

Replace `localhost` with your public IP:
```ini
[web]
52.xxx.xxx.xxx ansible_connection=ssh ansible_user=ubuntu
```

### 5. Run Ansible Playbook
```bash
ansible-playbook -i inventory.ini playbook.yml
```

### 6. Verify Deployment
```bash
# Open browser or use curl
curl http://52.xxx.xxx.xxx
```

You should see: "Sayt Ishlayapti!" (Site is Working!)

## Detailed Deployment

### Prerequisites Verification
```bash
# Check Terraform
terraform --version

# Check Ansible
ansible --version

# Check AWS CLI
aws --version
aws sts get-caller-identity
```

### Terraform Deployment Details

#### Initialize Terraform
```bash
cd terraform
terraform init

# Output:
# Terraform has been successfully configured!
```

#### Validate Configuration
```bash
terraform validate

# Output:
# Success! The configuration is valid.
```

#### Plan Deployment
```bash
terraform plan -out=tfplan

# Review resources that will be created
```

#### Apply Configuration
```bash
terraform apply tfplan

# Wait for completion (~2-3 minutes)
```

#### Terraform Outputs
```bash
terraform output

# Shows:
# instance_id = "i-0c1ac8a41498c1a9c"
# public_ip = "52.xxx.xxx.xxx"
```

### Ansible Configuration Details

#### Inventory Setup

**Option 1: SSH from EC2 Metadata**
```ini
[web]
localhost ansible_connection=local
```

**Option 2: SSH from Public IP**
```ini
[web]
52.xxx.xxx.xxx ansible_connection=ssh ansible_user=ubuntu
```

**Option 3: SSH with Key**
```ini
[web]
52.xxx.xxx.xxx ansible_connection=ssh \
  ansible_user=ubuntu \
  ansible_ssh_private_key_file=~/.ssh/aws-key.pem
```

#### Test Connectivity
```bash
ansible all -i inventory.ini -m ping

# Output:
# 52.xxx.xxx.xxx | SUCCESS => {
#     "ansible_facts": {
#         "discovered_interpreter_python": "/usr/bin/python3"
#     },
#     "changed": false,
#     "ping": "pong"
# }
```

#### Run Playbook
```bash
# Dry run (no changes)
ansible-playbook -i inventory.ini playbook.yml --check

# Apply changes
ansible-playbook -i inventory.ini playbook.yml

# Verbose output
ansible-playbook -i inventory.ini playbook.yml -v

# Very verbose
ansible-playbook -i inventory.ini playbook.yml -vv
```

### Verification Steps

#### 1. Check EC2 Instance
```bash
aws ec2 describe-instances --region eu-north-1 \
  --query 'Reservations[0].Instances[0].[PublicIpAddress,State.Name]'

# Output: ["52.xxx.xxx.xxx", "running"]
```

#### 2. SSH into Instance
```bash
ssh -i ~/.ssh/aws-key.pem ubuntu@52.xxx.xxx.xxx
```

#### 3. Check Nginx Status
```bash
curl http://52.xxx.xxx.xxx

# Or with verbose
curl -v http://52.xxx.xxx.xxx

# Check Nginx directly
sudo systemctl status nginx
```

#### 4. Check Web Root
```bash
sudo cat /var/www/html/index.html
```

## Troubleshooting

### Issue 1: Terraform State Lock
```bash
# Error: Resource instance already exists...

# Solution:
terraform refresh
terraform state list
terraform plan
```

### Issue 2: Permission Denied (SSH)
```bash
# Error: Permission denied (publickey).

# Solution:
chmod 600 ~/.ssh/aws-key.pem
ssh -i ~/.ssh/aws-key.pem ubuntu@public-ip
```

### Issue 3: Ansible Connection Timeout
```bash
# Error: UNREACHABLE! => {...}

# Solution:
# 1. Check security group allows port 22
aws ec2 describe-security-groups --group-ids sg-xxxxxx

# 2. Check SSH connectivity
ssh ubuntu@public-ip

# 3. Run with verbose
ansible-playbook -i inventory.ini playbook.yml -vvv
```

### Issue 4: Nginx Not Serving
```bash
# Error: Connection refused

# Solution:
sudo systemctl restart nginx
sudo systemctl status nginx
curl localhost
```

## Cleanup (Destroy Resources)

### Destroy with Terraform
```bash
cd terraform
terraform destroy

# Confirm deletion
# Type: yes
```

### Verify Deletion
```bash
aws ec2 describe-instances --region eu-north-1 \
  --query 'Reservations[].Instances[?State.Name==`running`]'

# Should return empty list
```

## Cost Optimization Tips

1. **Stop Instance When Not Needed**
   ```bash
   aws ec2 stop-instances --instance-ids i-xxxxxx
   aws ec2 start-instances --instance-ids i-xxxxxx
   ```

2. **Use t3.micro (Free Tier)**
   - Instance type is already configured
   - Elastic IP is free while associated

3. **Monitor Usage**
   ```bash
   aws ec2 describe-instances --region eu-north-1
   ```

## Advanced Configuration

### Custom Domain
1. Register domain (Route53 or external)
2. Update Nginx server_name in nginx.conf
3. Add SSL certificate (Let's Encrypt)

### Auto-Scaling
Modify Terraform to add:
- Load Balancer
- Auto Scaling Group
- CloudWatch Alarms

### Backup & Recovery
```bash
# Create AMI backup
aws ec2 create-image \
  --instance-id i-xxxxxx \
  --name "backup-$(date +%Y-%m-%d)"

# Restore from AMI
aws ec2 run-instances --image-id ami-xxxxxx
```

## Support

For issues or questions:
1. Check logs: `terraform show`, `ansible-playbook -vvv`
2. Review AWS documentation
3. Check Terraform/Ansible error messages
4. Open an issue on GitHub

---

**Happy Deploying!** 🚀
