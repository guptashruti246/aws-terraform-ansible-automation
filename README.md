# AWS Infrastructure Provisioning & Configuration Management

## Overview
This project demonstrates AWS EC2 infrastructure provisioning using Terraform
and multi-OS server configuration management using Ansible.

## Architecture
- AWS EC2 instances
- Ubuntu Ansible control node
- Ubuntu, Amazon Linux and Red Hat worker nodes
- Terraform for infrastructure provisioning
- Ansible for configuration management

## Ansible Implementation
- Host inventory management
- SSH connectivity and ping tests
- Ansible ad-hoc commands
- OS detection using Ansible facts
- Package management across Linux distributions
- Nginx installation and service management
- Docker package installation/update tasks

## Project Structure

- terraform/ - Terraform infrastructure code
- ansible/inventory/ - Development and production inventory templates
- ansible/playbooks/ - Ansible playbooks

## Tools
AWS | Terraform | Ansible | Linux | YAML | Git | GitHub

## Security
Sensitive credentials, private SSH keys, Terraform state files and
real server IP addresses are excluded from this repository.
