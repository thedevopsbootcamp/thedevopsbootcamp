.PHONY: all up down reload status ssh-ubuntu ssh-centos clean provision list test-connection help

# Default target
all: help

# Start all VMs
up:
	vagrant up

# Stop all VMs
down:
	vagrant halt

# Destroy all VMs
destroy:
	vagrant destroy -f

# Reload all VMs
reload:
	vagrant reload

# Show status of all VMs
status:
	vagrant status

# SSH into Ubuntu VM
ssh-ubuntu:
	vagrant ssh ubuntu

# SSH into CentOS VM
ssh-centos:
	vagrant ssh centos

# Clean up Vagrant files and logs
clean: destroy
	rm -rf .vagrant/
	rm -f *.log

# Run provisioning on existing VMs
provision:
	vagrant provision

# List all VMs
list:
	vagrant box list

# Test SSH connection between VMs
test-connection:
	@echo "Testing SSH from Ubuntu to CentOS..."
	@vagrant ssh ubuntu -c "ssh -o StrictHostKeyChecking=no vagrant@192.168.56.11 'echo SSH from Ubuntu to CentOS successful'"
	@echo "Testing SSH from CentOS to Ubuntu..."
	@vagrant ssh centos -c "ssh -o StrictHostKeyChecking=no vagrant@192.168.56.10 'echo SSH from CentOS to Ubuntu successful'"

# Show disk usage of VMs
disk-usage:
	@echo "Checking disk usage on Ubuntu VM..."
	@vagrant ssh ubuntu -c "df -h"
	@echo "\nChecking disk usage on CentOS VM..."
	@vagrant ssh centos -c "df -h"

# Show memory usage of VMs
memory-usage:
	@echo "Checking memory usage on Ubuntu VM..."
	@vagrant ssh ubuntu -c "free -h"
	@echo "\nChecking memory usage on CentOS VM..."
	@vagrant ssh centos -c "free -h"

# Show help
help:
	@echo "Available targets:"
	@echo "  up              - Start all VMs"
	@echo "  down            - Stop all VMs"
	@echo "  destroy         - Destroy all VMs"
	@echo "  reload          - Reload all VMs"
	@echo "  status          - Show status of all VMs"
	@echo "  ssh-ubuntu      - SSH into Ubuntu VM"
	@echo "  ssh-centos      - SSH into CentOS VM"
	@echo "  clean           - Clean up Vagrant files and destroy VMs"
	@echo "  provision       - Run provisioning on existing VMs"
	@echo "  list            - List all Vagrant boxes"
	@echo "  test-connection - Test SSH connectivity between VMs"
	@echo "  disk-usage      - Show disk usage of VMs"
	@echo "  memory-usage    - Show memory usage of VMs" 