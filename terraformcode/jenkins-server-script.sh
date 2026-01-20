#!/bin/bash
# -------------------------------------------------------------------
# Jenkins installation and tooling bootstrap script
# Runs automatically when EC2 instance starts
# -------------------------------------------------------------------

# Update system packages
yum update -y

# Install Java (required by Jenkins)
sudo yum install -y java-17-amazon-corretto

# Add Jenkins repository
wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo
rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

# Install Jenkins
yum install -y jenkins

# Enable and start Jenkins service
systemctl enable jenkins
systemctl start jenkins

# Install Git
yum install -y git

# Install Terraform v1.5.7
yum install -y yum-utils
wget https://releases.hashicorp.com/terraform/1.5.7/terraform_1.5.7_linux_amd64.zip
unzip terraform_1.5.7_linux_amd64.zip
mv terraform /usr/local/bin/
rm terraform_1.5.7_linux_amd64.zip

# Install kubectl
curl -o kubectl https://amazon-eks.s3.us-west-2.amazonaws.com/1.29.0/2023-12-19/bin/linux/amd64/kubectl
chmod +x kubectl
mv kubectl /usr/local/bin/

# Ensure Jenkins can use installed tools
usermod -aG docker jenkins || true
