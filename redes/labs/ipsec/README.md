# IPsec Site-to-Site VPN with Docker

This project implements a site-to-site IPsec VPN using Docker containers, demonstrating secure communication between two isolated networks. Each site has a VPN gateway and a client, with the gateways establishing an encrypted tunnel for inter-site communication.

## Architecture

```mermaid
graph LR
    %% Sites e Redes
    subgraph "Site A"
        NetA["172.30.1.0/24"]
        GWA["Gateway A 172.30.1.2 (172.30.0.3/2)"]
        CA["Client A 172.30.1.3"]
    end

    subgraph "Site B"
        NetB["172.30.2.0/24"]
        GWB["Gateway B 172.30.2.2"]
        CB["Client B 172.30.2.3"]
    end

    %% Conexões
    NetA <--> NetB
    GWA <--"IPsec Tunnel"--> GWB
    CA --> GWA
    CB --> GWB

    %% Estilo
    classDef network fill:#f9f,stroke:#333
    class NetA,NetB network
```

## Features

- Full site-to-site IPsec VPN using strongSwan
- IKEv2 with PSK authentication
- NAT traversal and policy-based routing
- Stateful firewall rules
- Dead Peer Detection (DPD)
- Comprehensive debugging and monitoring tools

## Prerequisites

- Docker
- Docker Compose
- Make

## Quick Start

1. Clone the repository
2. Start the environment:

```bash
make up
```

3. Test the VPN tunnel:
```bash
make test-tunnel
```


## Available Commands

- `make up` - Start all containers
- `make down` - Stop all containers
- `make status` - Check VPN connection status
- `make test` - Test basic connectivity
- `make debug` - Show detailed debugging information
- `make restart-vpn` - Restart IPsec services
- `make check-routes` - Display routing information
- `make test-tunnel` - Test VPN connectivity
- `make clean` - Clean up environment
- `make check-ipsec` - Check IPsec policies and state
- `make check-clients` - Check client configurations

## Project Structure

.
├── docker-compose.yml
├── Makefile
├── site-a/
│ ├── gateway/
│ │ ├── Dockerfile
│ │ ├── ipsec.conf
│ │ ├── ipsec.secrets
│ │ └── setup.sh
│ └── client/
│ └── setup-routes.sh
└── site-b/
├── gateway/
│ ├── Dockerfile
│ ├── ipsec.conf
│ ├── ipsec.secrets
│ └── setup.sh
└── client/
└── setup-routes.sh


## Network Configuration

### Site A
- Network: 172.30.1.0/24
- Gateway: 172.30.1.2
- Client: 172.30.1.3
- External IP: 172.30.0.3

### Site B
- Network: 172.30.2.0/24
- Gateway: 172.30.2.2
- Client: 172.30.2.3
- External IP: 172.30.0.2

## Security Features

- IPsec encryption for all inter-site traffic
- Stateful packet inspection
- NAT rules for secure routing
- Connection tracking
- Dead Peer Detection
- Secure key management

## Troubleshooting

1. Check VPN status:

```bash
make status
```

2. View detailed debug information:

```bash
make debug
```
3. Check routing tables:

```bash
make check-routes
```

4. Verify IPsec policies:

```bash
make check-ipsec
```

5. Test client connectivity:
```bash
make check-clients
```


## Development

The project uses:
- Ubuntu 20.04 base images
- strongSwan for IPsec implementation
- iptables for firewall rules
- Custom routing configurations

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

[Add your license here]

## Author

[@rmnobarra]