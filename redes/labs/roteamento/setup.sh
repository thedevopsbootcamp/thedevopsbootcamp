#!/bin/bash

# Create directories
mkdir -p configs/{router_a,router_b,router_c,router_d,router_e}

# Function to create daemons file
create_daemons_file() {
    cat > configs/$1/daemons << 'EOL'
zebra=yes
bgpd=no
ospfd=no
ospf6d=no
ripd=no
ripngd=no
isisd=no
pimd=no
ldpd=no
nhrpd=no
eigrpd=no
babeld=no
sharpd=no
pbrd=no
bfdd=no
fabricd=no
vrrpd=no
pathd=no
EOL
}

# Create daemons files for all routers
for router in router_a router_b router_c router_d router_e; do
    create_daemons_file $router
done

# Create router_a config
cat > configs/router_a/frr.conf << 'EOL'
frr version 8.1
frr defaults traditional
hostname router_a
!
ip route 172.16.2.0/24 172.16.1.3
ip route 172.16.3.0/24 172.16.1.3
ip route 172.16.4.0/24 172.16.1.3
!
line vty
EOL

# Create router_b config
cat > configs/router_b/frr.conf << 'EOL'
frr version 8.1
frr defaults traditional
hostname router_b
!
ip route 172.16.4.0/24 172.16.3.3
!
line vty
EOL

# Create router_c config
cat > configs/router_c/frr.conf << 'EOL'
frr version 8.1
frr defaults traditional
hostname router_c
!
ip route 172.16.1.0/24 172.16.2.2
ip route 172.16.3.0/24 172.16.2.2
ip route 172.16.4.0/24 172.16.2.2
!
line vty
EOL

# Create router_d config
cat > configs/router_d/frr.conf << 'EOL'
frr version 8.1
frr defaults traditional
hostname router_d
!
ip route 172.16.1.0/24 172.16.3.2
ip route 172.16.2.0/24 172.16.3.2
!
line vty
EOL

# Create router_e config
cat > configs/router_e/frr.conf << 'EOL'
frr version 8.1
frr defaults traditional
hostname router_e
!
ip route 172.16.1.0/24 172.16.4.2
ip route 172.16.2.0/24 172.16.4.2
ip route 172.16.3.0/24 172.16.4.2
!
line vty
EOL

# Set permissions
chmod 644 configs/*/frr.conf
chmod 644 configs/*/daemons 