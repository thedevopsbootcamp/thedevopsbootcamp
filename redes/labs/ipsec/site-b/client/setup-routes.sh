#!/bin/bash

# Wait longer for network and VPN to be ready
sleep 10

echo "Starting route configuration for Site B client..."

# Get our IP address and gateway
CLIENT_IP=$(ip -4 addr show eth0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
echo "Client IP: $CLIENT_IP"

if [ -z "$CLIENT_IP" ]; then
    echo "Error: Could not determine client IP"
    exit 1
fi

NETWORK="172.30.2.0/24"
GATEWAY="172.30.2.2"
REMOTE_NETWORK="172.30.1.0/24"

echo "Network: $NETWORK"
echo "Gateway: $GATEWAY"
echo "Remote Network: $REMOTE_NETWORK"

# Clear any existing routes
echo "Clearing existing routes..."
ip route flush table main

# Add network route
echo "Adding network route..."
ip route add $NETWORK dev eth0 proto kernel scope link src $CLIENT_IP

# Add route to Site A network through Site B gateway
echo "Adding route to remote network..."
ip route add $REMOTE_NETWORK via $GATEWAY

# Add default route through gateway
echo "Adding default route..."
ip route add default via $GATEWAY

echo "Current routes:"
ip route

# Test gateway connectivity
echo "Testing gateway connectivity..."
ping -c 1 $GATEWAY

# Keep container running
echo "Route configuration complete. Keeping container alive..."
sleep infinity 