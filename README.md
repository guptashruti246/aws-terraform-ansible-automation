# AWS Infrastructure Provisioning & Configuration Management

## Project Overview

This project demonstrates AWS infrastructure provisioning using Terraform and configuration management using Ansible.

Terraform provisions EC2 infrastructure on AWS, while Ansible automates configuration and management of multiple Linux worker nodes through SSH.

## Architecture

```text
                  Terraform
                      |
                      v
              AWS Infrastructure
                      |
          +-----------+-----------+
          |                       |
          v                       v
   Ansible Control Node       EC2 Worker Nodes
        (Ubuntu)                    |
                          +---------+---------+
                          |         |         |
                       Ubuntu   Amazon      Red Hat
                                Linux
```

## Technology Stack

- **Cloud Platform:** AWS
- **Infrastructure as Code:** Terraform
- **Configuration Management:** Ansible
- **Compute:** AWS EC2
- **Operating Systems:** Ubuntu, Amazon Linux, Red Hat
- **Configuration Language:** YAML
- **Version Control:** Git and GitHub

## Implementation

### 1. Terraform – Infrastructure Provisioning

- Provisioned AWS EC2 instances for the Ansible control node and worker nodes.
- Configured AWS security groups and SSH key-pair access.
- Used Terraform variables and `for_each` to manage multiple EC2 instances.
- Configured AMI IDs, instance types and storage.
- Organized infrastructure definitions into Terraform configuration files.

### 2. Ansible – Configuration Management

- Configured inventory files to manage multiple Linux worker nodes.
- Established SSH connectivity between the control node and managed hosts.
- Verified connectivity using Ansible ping ad-hoc commands.
- Executed ad-hoc commands to retrieve system information, date and uptime.
- Used Ansible facts to identify operating systems.
- Automated package management across Linux distributions.
- Installed and managed Nginx on Ubuntu.
- Created OS-aware package-management tasks for Docker on supported distributions.

## Repository Structure

```text
aws-terraform-ansible-automation/
│
├── terraform/
│   ├── ec2.tf
│   ├── variables.tf
│   └── .terraform.lock.hcl
│
├── ansible/
│   ├── inventory/
│   │   ├── dev
│   │   └── prd
│   │
│   └── playbooks/
│       ├── install-nginx.yml
│       ├── install_package.yml
│       └── show_date.yml
│
├── .gitignore
└── README
