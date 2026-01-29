Generate a ipsec vpn site to site with docker, with features:
2 sites: Site A and site B
Each site has a client behind your vpn gateway.
Only vpn gateways on side A and sibe B are direct connected.
Both clients must be reach each other through vpn tunnel.
All configuration files must be mounted in gateways containers.
generate a makefile to spin up, check and destroy this environment.