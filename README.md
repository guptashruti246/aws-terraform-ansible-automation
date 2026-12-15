# AWS Infrastructure Provisioning & Configuration Management

## Project Overview

This project demonstrates AWS infrastructure provisioning using Terraform and configuration management using Ansible.

Terraform provisions EC2 infrastructure, while Ansible manages Linux worker nodes through SSH.

## Architecture

- AWS EC2 infrastructure
- Ubuntu Ansible control node
- Ubuntu worker node
- Red Hat worker node
- Terraform for infrastructure provisioning
- Ansible for configuration management

## Technology Stack

- AWS EC2
- Terraform
- Ansible
- Ubuntu Linux
- Red Hat Linux
- YAML
- Git and GitHub
- Nginx
- Docker

## Implementation

### Terraform

- Provisioned EC2 infrastructure using Terraform.
- Used variables and `for_each` to manage multiple instances.
- Configured AMIs, instance types, storage and security groups.

### Ansible

- Configured static inventories for managed Linux hosts.
- Established SSH connectivity between the control node and workers.
- Used ad-hoc commands to verify connectivity.
- Retrieved system information, date and uptime.
- Used Ansible facts and conditional tasks for OS-specific configuration.
- Installed and managed Nginx on Ubuntu and Red Hat.
- Deployed a custom HTML webpage using Ansible.
- Created a reusable Docker role with tasks, handlers and metadata.
- Practised Ansible Vault for handling sensitive variables.

## Repository Structure

```text
aws-terraform-ansible-automation/
├── terraform/
│   ├── ec2.tf
│   ├── variables.tf
│   └── .terraform.lock.hcl
├── ansible/
│   ├── inventory/
│   │   ├── dev
│   │   └── prd
│   ├── playbooks/
│   │   ├── install-nginx.yml
│   │   ├── setup_nginx.yml
│   │   ├── install_package.yml
│   │   ├── show_date.yml
│   │   ├── install_docker_with_role.yml
│   │   └── files/
│   │       └── index.html
│   └── roles/
│       └── docker/
│           ├── tasks/
│           ├── handlers/
│           ├── meta/
│           └── README.md
├── .gitignore
└── README.md
Running Ansible Playbooks
Update the sample inventory files with your own host addresses and configure SSH authentication locally.

Run playbooks from the repository root:

ansible-playbook -i ansible/inventory ansible/playbooks/show_date.yml

ansible-playbook -i ansible/inventory ansible/playbooks/setup_nginx.yml

ansible-playbook -i ansible/inventory ansible/playbooks/install_docker_with_role.yml

The Red Hat Docker CE repository must be configured before running the Docker role on Red Hat hosts.
Security
- Private SSH keys are excluded from version control.
- Terraform state files are excluded.
- Public inventory files use example IP addresses.
- Vault password files and sensitive local files are excluded.
- Credentials should not be committed to the repository.
Learning Outcomes
Hands-on practice with AWS EC2, Terraform, Linux administration, SSH, Ansible inventories, ad-hoc commands, playbooks, OS-specific tasks, roles, Nginx deployment, Docker installation and Ansible Vault.
