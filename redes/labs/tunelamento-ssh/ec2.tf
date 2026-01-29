resource "aws_instance" "bastion-host" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = aws_key_pair.generated_key.key_name

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              sed -i '/AllowTcpForwarding/d' /etc/ssh/sshd_config
              sed -i '/PermitOpen/d' /etc/ssh/sshd_config
              sed -i '/GatewayPorts/d' /etc/ssh/sshd_config
              echo 'GatewayPorts yes' >> /etc/ssh/sshd_config
              systemctl restart sshd
              yum install httpd -y
              systemctl enable httpd
              systemctl start httpd
              EOF

  tags = {
    Name = "EC2-Instance"
  }

}

output "instance_public_ip" {
  value = aws_instance.bastion-host.public_ip
}

resource "aws_instance" "nginx-server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name              = aws_key_pair.generated_key.key_name
  associate_public_ip_address = false

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install nginx -y
              systemctl enable nginx
              systemctl start nginx
              EOF

  tags = {
    Name = "Nginx-Server"
  }
}

output "nginx_private_ip" {
  value = aws_instance.nginx-server.private_ip
} 