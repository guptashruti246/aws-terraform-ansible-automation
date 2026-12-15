# AWS Infrastructure Provisioning & Configuration Management

**Terraform | AWS EC2 | Ansible | Linux | Docker | Nginx**

## Overview

This project implements an automated infrastructure provisioning and configuration management workflow on AWS using Terraform and Ansible.

Terraform is used to provision multiple EC2 instances through reusable resource definitions, while Ansible manages the configuration of Linux servers from a centralized control node.

The environment consists of an Ubuntu-based Ansible control node and multiple Linux worker instances running Ubuntu, Red Hat and Amazon Linux. Ansible uses SSH connectivity, static inventories, ad-hoc commands, playbooks and reusable roles to automate server configuration.

The implementation covers the infrastructure lifecycle from EC2 provisioning to software installation, service configuration and web server deployment.

## Infrastructure Architecture

The infrastructure follows a centralized configuration management model.

```mermaid
flowchart TD
    A["Terraform Configuration"] --> B["AWS EC2 Infrastructure"]
    B --> C["Ubuntu Control Node"]
    B --> D["Ubuntu Worker"]
    B --> E["Red Hat Worker"]
    B --> F["Amazon Linux Worker"]
    C --> G["Ansible Configuration Management"]
    G --> H["Dev Inventory"]
    G --> I["Prod Inventory"]
    G -->|SSH| D
    G -->|SSH| E
    G -->|SSH| F
    D --> J["Docker / Nginx"]
    E --> K["Docker / Nginx"]
    F --> L["Linux Package Management"]
```

## Technology Stack

| Category | Tools / Technologies |
|---|---|
| Cloud Platform | Amazon Web Services |
| Compute | Amazon EC2 |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Operating Systems | Ubuntu, Red Hat, Amazon Linux |
| Container Runtime | Docker |
| Web Server | Nginx |
| Automation | YAML, Ansible Playbooks, Roles |
| Version Control | Git, GitHub |

## 1. Infrastructure Provisioning with Terraform

AWS infrastructure is defined and provisioned using Terraform.

**Implementation:**

- Configured the AWS provider and infrastructure resources.
- Provisioned four EC2 instances using a common resource definition.
- Used a map variable to define instance-specific AMI and operating system information.
- Implemented `for_each` to create multiple instances from a single resource block.
- Configured EC2 key-pair association and security groups.
- Defined root EBS volumes using GP3 storage.
- Organized infrastructure configuration into separate Terraform files.

**Key concept:** Resource iteration using `for_each` reduces repetitive resource definitions and provides a structured way to manage multiple instances.

## 2. Ansible Control Node and Inventory Management

An Ubuntu EC2 instance is configured as the Ansible control node. It communicates with managed Linux instances over SSH.

**Implementation:**

- Configured SSH-based remote connectivity.
- Created separate static inventory files for Dev and Prod environments.
- Organized managed hosts under inventory groups.
- Configured connection users, SSH key paths and Python interpreter settings.
- Used Ansible ad-hoc commands to execute tasks on remote hosts.
- Verified connectivity using the Ansible ping module.

**System discovery and administration:**

- Retrieved operating system information using the Ansible setup module.
- Used Ansible facts to identify OS families and distributions.
- Executed remote commands to retrieve system date and uptime.
- Used conditional execution to handle differences between Linux distributions.

## 3. Cross-Platform Package Management

Ansible playbooks use operating system facts and conditional tasks to perform package management across different Linux distributions.

The implementation includes:

- APT package management for Ubuntu.
- DNF package management for Red Hat-based systems.
- Distribution-specific conditions for Amazon Linux package operations.
- Package installation and update tasks based on the detected operating system.

This approach allows a shared automation workflow to account for differences in Linux package management.

## 4. Nginx Installation and Web Deployment

A cross-platform Ansible playbook automates Nginx installation and custom webpage deployment on Ubuntu and Red Hat workers.

**Configuration tasks:**

- Installs Nginx using the appropriate package manager.
- Determines the web root based on the operating system family.
- Configures web directory ownership and permissions.
- Removes the default Nginx landing page.
- Copies a custom `index.html` file to the web server document root.
- Ensures the Nginx service is started and enabled.

The result is a custom webpage deployed to the managed Linux servers through Ansible.

## 5. Docker Installation Using a Reusable Ansible Role

A dedicated Docker role was developed to separate installation and configuration logic into reusable components.

**Role capabilities:**

- Updates the Ubuntu package cache.
- Installs Docker using `docker.io` on Debian-based systems.
- Installs Docker CE packages on Red Hat-based systems.
- Creates the Docker group.
- Adds the configured login user to the Docker group.
- Starts and enables the Docker service.
- Retrieves and displays the installed Docker version.

**Role structure:**

```text
ansible/roles/docker/
├── tasks/
│   └── main.yml
├── handlers/
│   └── main.yml
├── meta/
│   └── main.yml
└── README.md
```

The role uses separate task, handler and metadata files to keep configuration modular and maintainable.

The Red Hat Docker CE repository is configured as a prerequisite for package installation.

## 6. Automation Workflow

The following commands can be executed from the repository root.

**Verify connectivity**

```bash
ansible -i ansible/inventory/dev servers -m ping
```

**Retrieve system information**

```bash
ansible worker-amazon -m setup
```

**Run system administration tasks**

```bash
ansible-playbook -i ansible/inventory/dev ansible/playbooks/show_date.yml
```

**Deploy Nginx and the custom webpage**

```bash
ansible-playbook -i ansible/inventory/dev ansible/playbooks/setup_nginx.yml
```

**Execute the Docker role**

```bash
ansible-playbook -i ansible/inventory/dev ansible/playbooks/install_docker_with_role.yml
```

**Verify Prod inventory connectivity**

```bash
ansible -i ansible/inventory/prd servers -m ping
```

Before execution, update inventory host addresses and SSH authentication details for the target environment.

## 7. Project Screenshots

### AWS EC2 Infrastructure

The provisioned control node and managed worker instances.

![EC2 Infrastructure](screenshots/01-ec2-instances.jpg)

### Ansible Connectivity

SSH connectivity verification between the control node and managed hosts.

![Ansible Connectivity](screenshots/02-ansible-connectivity.jpg)

### Docker Role Execution

Docker installation and configuration using the reusable Ansible role.

![Docker Role Execution](screenshots/03-docker-role-success.jpg)

### Nginx Deployment

Ansible playbook execution for Nginx installation and configuration.

![Nginx Deployment](screenshots/04-nginx-deployment.jpg)

### Custom Webpage Deployment

Custom HTML webpage served through Nginx on the managed instances.

![Custom Nginx Webpage](screenshots/05-custom-nginx-page.jpg)

### Dev Inventory Configuration

Static inventory configuration for the Dev environment.

![Dev Inventory](screenshots/06-dev-inventory.jpg)

### Cross-Platform Installation

Package installation and configuration across Linux distributions.

![Cross Platform Installation](screenshots/07-cross-platform-installation.jpg)

## 8. Repository Structure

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
│   ├── playbooks/
│   │   ├── install-nginx.yml
│   │   ├── setup_nginx.yml
│   │   ├── install_package.yml
│   │   ├── show_date.yml
│   │   ├── install_docker_with_role.yml
│   │   └── files/
│   │       └── index.html
│   │
│   └── roles/
│       └── docker/
│           ├── tasks/
│           ├── handlers/
│           ├── meta/
│           └── README.md
│
├── screenshots/
├── .gitignore
├── ansible.cfg
└── README.md
```

## 9. Security and Repository Management

- Excluded private SSH keys and sensitive local files from version control.
- Configured `.gitignore` to exclude Terraform state files and local environment directories.
- Used placeholder values in public inventory examples.
- Practised Ansible Vault for sensitive variable management.
- Kept SSH authentication material outside the public repository.

## 10. Skills Demonstrated

- AWS EC2 infrastructure provisioning.
- Terraform variables, resource definitions and `for_each`.
- Linux administration across multiple distributions.
- SSH connectivity and remote server management.
- Ansible static inventories and ad-hoc commands.
- Ansible facts and conditional task execution.
- Playbook development and reusable role structure.
- Docker installation and service configuration.
- Nginx installation and custom webpage deployment.
- Git version control and repository organization.
