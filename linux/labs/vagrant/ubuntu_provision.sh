#!/bin/bash

# Update package lists
apt-get update

# Install Ansible
apt-get install -y ansible

# Generate SSH key if it doesn't exist
if [ ! -f /home/vagrant/.ssh/id_rsa ]; then
    sudo -u vagrant ssh-keygen -t rsa -N "" -f /home/vagrant/.ssh/id_rsa
fi 