# AWS Infrastructure Provisioning & Configuration Management

## Project Overview

This project demonstrates AWS infrastructure provisioning using Terraform and configuration management using Ansible.

Terraform provisions EC2 infrastructure on AWS, while Ansible automates configuration and management of multiple Linux worker nodes through SSH.

## Architecture

Terraform
   |
   v
AWS Infrastructure
   |
   +-- Ansible Control Node (Ubuntu)
   |
   +-- Ubuntu Worker
   |
   +-- Amazon Linux Worker
   |
   +-- Red Hat Worker

## Technology Stack

- AWS EC2
- Terraform
- Ansible
- Ubuntu Linux
- Amazon Linux
- Red Hat Linux
- YAML
- Git and GitHub

## Implementation

### Terraform

- Provisioned AWS EC2 instances for the Ansible control node and worker nodes.
- Configured security groups and SSH key-pair access.
- Used Terraform variables and for_each to manage multiple instances.
- Configured AMIs, instance types and storage.

### Ansible

- Configured inventory files to manage worker nodes.
- Established SSH connectivity between control and worker nodes.
- Verified connectivity using Ansible ping ad-hoc commands.
- Executed commands to retrieve system information, date and uptime.
- Used Ansible facts to identify operating systems.
- Automated package management across Linux distributions.
- Installed and managed Nginx on Ubuntu.
- Created Docker package-management tasks for supported distributions.

## Repository Structure

aws-terraform-ansible-automation/
- terraform/
  - ec2.tf
  - variables.tf
  - .terraform.lock.hcl
- ansible/
  - inventory/
    - dev
    - prd
  - playbooks/
    - install-nginx.yml
    - install_package.yml
    - show_date.yml
- .gitignore
- README.md

## Security

- Private SSH keys are excluded from version control.
- Terraform state files are excluded.
- Real server IP addresses are not published.
- Credentials are not stored in the repository.

## Learning Outcomes

Hands-on experience with AWS EC2 provisioning, Terraform, Linux administration, SSH connectivity, Ansible inventories, ad-hoc commands, playbooks and multi-OS configuration management.
