ssh -L localhost:8080:172.20.3.94:80 -i ec2-key.pem ec2-user@107.23.247.164

ss -ntpl
terraform output

ssh -L localhost:2222:172.20.3.94:22 -i ec2-key.pem ec2-user@107.23.247.164
ssh -i ec2-key.pem ec2-user@localhost
ssh -i ec2-key.pem -p 2222 ec2-user@localhost

ssh -L localhost:8080:172.20.3.94:80 -i ec2-key.pem ec2-user@107.23.247.164
docker ps
ss -ntplk
ss -ntpl
curl http://localhost:8080
make apply

ssh -L localhost:8080:172.20.3.94:80 -i ec2-key.pem ec2-user@107.23.247.164
ssh -i ec2-key.pem -p 2222 ec2-user@localhost

make ssh

ssh -L localhost:8080:localhost:80 -i ec2-key.pem ec2-user@107.23.247.164

ss -ntpl
docker run -d -p 80:80 nginx

ssh -R localhost:80:localhost:8080 ec2-user@107.23.247.164
ssh -R localhost:80:localhost:8080 -i ec2-key.pem ec2-user@107.23.247.164
ssh -R 0.0.0.0:8080:localhost:80 -i ec2-key.pem ec2-user@107.23.247.164

terraform apply --auto-approve
aws-vault exec flexa
unset AWS_VAULT
aws-vault exec flexa
terraform apply --auto-approve

ssh -R 0.0.0.0:8080:localhost:80 -i ec2-key.pem ec2-user@107.23.247.164
ss -ntpl
make ssh
make apply

ssh -R 0.0.0.0:8080:localhost:80 -i ec2-key.pem ec2-user@3.82.26.172
ip r

ssh -R 0.0.0.0:8080:192.168.0.1:80 -i ec2-key.pem ec2-user@3.82.26.172

nmap -T4 -p- --open 192.168.0.0/24\n
sudo apt install nmap
nmap -T4 -p- --open 192.168.0.0/24\n
configura_zsh
ssh -D 8123 -i ec2-key.pem ec2-user@3.82.26.172
