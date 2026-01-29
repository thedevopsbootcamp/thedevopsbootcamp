# Static Routing Network Simulation

## Overview
This project demonstrates static routing concepts using Docker containers to simulate a network topology with five routers. It's designed as an educational tool for understanding how static routing works in practice.

## Diagram

```mermaid
graph TB
    subgraph Network Topology
        A[Router A<br>172.16.1.2] --- |net_ab<br>172.16.1.0/24| B[Router B<br>172.16.1.3<br>172.16.2.2<br>172.16.3.2]
        B --- |net_bc<br>172.16.2.0/24| C[Router C<br>172.16.2.3]
        B --- |net_bd<br>172.16.3.0/24| D[Router D<br>172.16.3.3<br>172.16.4.2]
        D --- |net_de<br>172.16.4.0/24| E[Router E<br>172.16.4.3]
        
        %% Styling
        classDef router fill:#f9f,stroke:#333,stroke-width:2px;
        classDef central fill:#bbf,stroke:#333,stroke-width:2px;
        
        class A,C,E router;
        class B,D central;
        
        %% Tooltip information
        click A "Router A - Edge Router" "Router A Details"
        click B "Router B - Central Router" "Router B Details"
        click C "Router C - Edge Router" "Router C Details"
        click D "Router D - Transit Router" "Router D Details"
        click E "Router E - Edge Router" "Router E Details"
    end
```

## Network Topology
The network consists of 5 routers (A, B, C, D, and E) connected in the following configuration:
- Router A connects to Router C through Router B
- Router D connects to Router E through Router B
- Router B acts as a central node connecting all paths

### Network Subnets
- Net AB (172.16.1.0/24): Connects Router A and B
- Net BC (172.16.2.0/24): Connects Router B and C
- Net BD (172.16.3.0/24): Connects Router B and D
- Net DE (172.16.4.0/24): Connects Router D and E

## Prerequisites
- Docker
- Docker Compose
- Make

## Project Structure

.
├── docker-compose.yml # Container and network definitions
├── setup.sh # Initial configuration script
├── Makefile # Build and management commands
└── configs/ # Router configurations
    ├── router_a/
    ├── router_b/
    ├── router_c/
    ├── router_d/
    └── router_e/

## Quick Start
1. Start the environment:
```bash
make up
```

2. Check the status and test connectivity:
```bash
make status
```

3. Shut down the environment:
```bash
make down
```

## Available Commands
- `make setup`: Initialize router configurations
- `make up`: Start the network environment
- `make down`: Stop all containers
- `make status`: Check container status and test connectivity
- `make clean`: Remove all containers and configurations

## Technical Details
- Uses FRRouting (FRR) for routing functionality
- Implements static routing tables for each router
- Runs in privileged Docker containers
- Each router has its own dedicated configuration files:
  - `frr.conf`: Routing configuration
  - `daemons`: FRR daemon settings

## Testing
The environment includes basic connectivity tests:
- Ping test from Router A to Router C
- Ping test from Router D to Router E

## Notes
- All routers run the latest FRRouting image
- Only the Zebra daemon is enabled for basic routing functionality
- Static routes are pre-configured for each router
- The network uses private IP address ranges (172.16.x.x)