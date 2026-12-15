# Docker Ansible Role

## Overview

Installs and manages Docker on Ubuntu and Red Hat Linux systems.

## Tasks

- Updates the Ubuntu package cache.
- Installs Docker using the distribution-specific package manager.
- Ensures the Docker group exists.
- Adds the remote login user to the Docker group.
- Starts and enables the Docker service.
- Displays the installed Docker version.

## Requirements

- Ansible installed on the control node.
- SSH connectivity to managed hosts.
- Privilege escalation (sudo) access.
- For Red Hat systems, the Docker CE repository must be configured before running this role.

## Usage

Run from the Ansible project directory:

    ansible-playbook -i inventory playbooks/install_docker_with_role.yml

The inventory must contain a group named `servers`.

## Supported platforms

- Ubuntu (Debian family)
- Red Hat Enterprise Linux (RedHat family)

## Note

The Red Hat Docker CE repository was configured separately during the original lab. Repository configuration is not currently automated by this role.
