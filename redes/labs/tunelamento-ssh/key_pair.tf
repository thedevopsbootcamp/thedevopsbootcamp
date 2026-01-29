resource "tls_private_key" "key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "generated_key" {
  key_name   = "ec2-key"
  public_key = tls_private_key.key.public_key_openssh
}

# Save private key locally
resource "local_file" "private_key" {
  content  = tls_private_key.key.private_key_pem
  filename = "ec2-key.pem"

  provisioner "local-exec" {
    command = "chmod 400 ec2-key.pem"
  }
} 