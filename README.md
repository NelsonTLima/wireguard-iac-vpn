# WIREGUARD INFRASTRUCTURE AS CODE

## ABOUT:

This is a simple infrastructure-as-code project designed to set up a WireGuard VPN server running on an EC2 instance.

### Tools:

- ![aws](https://img.shields.io/badge/Amazon_AWS-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
- ![ansible](https://img.shields.io/badge/Ansible-000000?style=for-the-badge&logo=Ansible&logoColor=white)
- ![terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)

## HOW TO EXECUTE:

### Dependencies

This project depends on ***Terraform*** and a ***Python*** virtual environment with ***Ansible***.

1. Terraform installation directives are easily found at [terraform.io](terraform.io)

2. Set a Python virtual environment with Ansible.

```bash
# Project root directory.

# Create venv
python3 -m venv .venv

# Activate venv
source .venv/bin/activate

# Install requirements
pip install -r python.requirements.txt
ansible-galaxy collection install -r ansible.requirements.yml
```

###  Configuration and testing

3. Set AWS credentials and other variables:

At ./terraform
- credentials.auto.tfvars: defines Terraform secret vars for managing AWS.

At ./ansible
- playbook.yaml: Imports Ansible roles and defines other variables such as hostname.

At ./wireguard
- wg0.conf: Defines the WireGuard wg0 interface configuration.

4. Check Terraform plan.

```bash
# ./terraform directory
terraform plan
```

### Execution

5. Deploy the entire infrastructure.

```bash
# ./terraform directory
terraform apply
```
