#!/bin/bash

# Wait for network to be ready
sleep 5

# Enable IP forwarding
echo 1 > /proc/sys/net/ipv4/ip_forward

# Clear any existing rules
iptables -F
iptables -t nat -F
iptables -t mangle -F
iptables -X

# Default policies
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -P OUTPUT ACCEPT

# Basic network setup
ip route add 172.30.2.0/24 dev eth1
ip route add 172.30.0.0/24 dev eth0
ip route add default via 172.30.0.1 dev eth0

# Allow established connections
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i lo -j ACCEPT

# Allow all traffic from internal network
iptables -A INPUT -i eth1 -j ACCEPT

# Allow IPsec traffic
iptables -A INPUT -p udp --dport 500 -j ACCEPT
iptables -A INPUT -p udp --dport 4500 -j ACCEPT
iptables -A INPUT -p esp -j ACCEPT
iptables -A INPUT -p ah -j ACCEPT

# NAT rules (before masquerade)
iptables -t nat -A POSTROUTING -s 172.30.2.0/24 -d 172.30.1.0/24 -j ACCEPT

# General NAT
iptables -t nat -A POSTROUTING -s 172.30.2.0/24 ! -d 172.30.0.0/16 -o eth0 -j MASQUERADE

# Forward rules
iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
iptables -A FORWARD -i eth0 -o eth1 -m state --state RELATED,ESTABLISHED -j ACCEPT

# IPsec specific rules
iptables -A FORWARD -m policy --dir in --pol ipsec -j ACCEPT
iptables -A FORWARD -m policy --dir out --pol ipsec -j ACCEPT

# Allow ICMP (ping)
iptables -A INPUT -p icmp -j ACCEPT
iptables -A FORWARD -p icmp -j ACCEPT

# Add specific route for VPN traffic
ip route add 172.30.1.0/24 via 172.30.0.3 dev eth0

# Save all rules
iptables-save > /etc/iptables.rules

echo "Routes on Site B Gateway:"
ip route
echo "IPtables rules on Site B Gateway:"
iptables -L -v -n
echo "NAT rules on Site B Gateway:"
iptables -t nat -L -v -n

# Start IPsec
ipsec restart
sleep 2
ipsec start --nofork 