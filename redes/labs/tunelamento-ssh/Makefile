.PHONY: init plan apply destroy ssh clean

# Default target
all: init plan apply

# Initialize Terraform
init:
	terraform init

# Plan the changes
plan:
	terraform plan

# Apply the changes and save the public IP to a file
apply:
	terraform apply -auto-approve
	terraform output instance_public_ip | tr -d '"' > .public_ip

# SSH into the bastion host
ssh:
	@if [ ! -f .public_ip ]; then \
		echo "Public IP file not found. Run 'make apply' first."; \
		exit 1; \
	fi
	@echo "Connecting to EC2 instance..."
	ssh -i ec2-key.pem ec2-user@$$(cat .public_ip)

# Destroy the infrastructure
destroy:
	terraform destroy -auto-approve

# Clean up local files
clean:
	rm -f .public_ip ec2-key.pem
	rm -rf .terraform
	rm -f .terraform.lock.hcl