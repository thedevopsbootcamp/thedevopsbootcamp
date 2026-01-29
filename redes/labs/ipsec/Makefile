.PHONY: up down status test clean debug restart-vpn check-routes test-tunnel test-full inject-routes restart-all

up:
	docker-compose up -d

down:
	docker-compose down

status:
	@echo "Checking VPN Status..."
	@docker-compose exec site_a_gateway ipsec status
	@docker-compose exec site_b_gateway ipsec status

test:
	@echo "Testing connectivity from Site A client to Site B client..."
	@docker-compose exec site_a_client ping -c 4 $(shell docker-compose exec site_b_client hostname -i)
	@echo "\nTesting connectivity from Site B client to Site A client..."
	@docker-compose exec site_b_client ping -c 4 $(shell docker-compose exec site_a_client hostname -i)

clean:
	docker-compose down -v
	docker system prune -f 

debug:
	@echo "Checking IPsec status on Site A Gateway..."
	@docker-compose exec site_a_gateway ipsec statusall
	@echo "\nChecking routes on Site A Gateway..."
	@docker-compose exec site_a_gateway ip route
	@echo "\nChecking interfaces on Site A Gateway..."
	@docker-compose exec site_a_gateway ip addr
	@echo "\nChecking NAT rules on Site A Gateway..."
	@docker-compose exec site_a_gateway iptables -t nat -L -n -v
	@echo "\nChecking IPsec status on Site B Gateway..."
	@docker-compose exec site_b_gateway ipsec statusall
	@echo "\nChecking routes on Site B Gateway..."
	@docker-compose exec site_b_gateway ip route
	@echo "\nChecking interfaces on Site B Gateway..."
	@docker-compose exec site_b_gateway ip addr
	@echo "\nChecking NAT rules on Site B Gateway..."
	@docker-compose exec site_b_gateway iptables -t nat -L -n -v
	@echo "\nChecking IPsec logs on Site A..."
	@docker-compose exec site_a_gateway grep -i "charon" /var/log/syslog | tail -n 20
	@echo "\nChecking IPsec logs on Site B..."
	@docker-compose exec site_b_gateway grep -i "charon" /var/log/syslog | tail -n 20

restart-vpn:
	@echo "Restarting IPsec on both gateways..."
	@docker-compose exec site_a_gateway ipsec restart
	@docker-compose exec site_b_gateway ipsec restart
	@echo "Waiting for tunnel to establish..."
	@sleep 5
	@make status 

check-routes:
	@echo "Checking routes on Site A client..."
	@docker-compose exec site_a_client ip route
	@echo "\nChecking routes on Site B client..."
	@docker-compose exec site_b_client ip route
	@echo "\nChecking iptables on Site A gateway..."
	@docker-compose exec site_a_gateway iptables -L -n -v
	@echo "\nChecking iptables on Site B gateway..."
	@docker-compose exec site_b_gateway iptables -L -n -v 

test-tunnel:
	@echo "Testing VPN tunnel from Site A client to Site B client..."
	@docker-compose exec site_a_client ping -c 4 172.30.2.3
	@echo "\nTesting VPN tunnel from Site B client to Site A client..."
	@docker-compose exec site_b_client ping -c 4 172.30.1.3
	@echo "\nChecking IPsec traffic on Site A Gateway..."
	@docker-compose exec site_a_gateway ipsec statusall | grep bytes
	@echo "\nChecking IPsec traffic on Site B Gateway..."
	@docker-compose exec site_b_gateway ipsec statusall | grep bytes 

test-full:
	@echo "Checking routes on Site A Gateway..."
	@docker-compose exec site_a_gateway ip route
	@echo "\nChecking routes on Site B Gateway..."
	@docker-compose exec site_b_gateway ip route
	@echo "\nChecking routes on Site A Client..."
	@docker-compose exec site_a_client ip route
	@echo "\nChecking routes on Site B Client..."
	@docker-compose exec site_b_client ip route
	@echo "\nTesting ping from Site A Client to Site B Client..."
	@docker-compose exec site_a_client ping -c 4 172.30.1.3
	@echo "\nTesting ping from Site B Client to Site A Client..."
	@docker-compose exec site_b_client ping -c 4 172.30.2.3
	@echo "\nChecking IPsec status on Site A Gateway..."
	@docker-compose exec site_a_gateway ipsec statusall
	@echo "\nChecking IPsec status on Site B Gateway..."
	@docker-compose exec site_b_gateway ipsec statusall 

check-ipsec:
	@echo "Checking IPsec policies on Site A Gateway..."
	@docker-compose exec site_a_gateway ip xfrm policy
	@echo "\nChecking IPsec state on Site A Gateway..."
	@docker-compose exec site_a_gateway ip xfrm state
	@echo "\nChecking IPsec policies on Site B Gateway..."
	@docker-compose exec site_b_gateway ip xfrm policy
	@echo "\nChecking IPsec state on Site B Gateway..."
	@docker-compose exec site_b_gateway ip xfrm state 

check-clients:
	@echo "Site A Client Configuration:"
	@docker-compose exec site_a_client ip addr
	@echo "\nSite A Client Routes:"
	@docker-compose exec site_a_client ip route
	@echo "\nSite A Client Gateway Ping:"
	@docker-compose exec site_a_client ping -c 2 172.30.1.2
	@echo "\nSite B Client Configuration:"
	@docker-compose exec site_b_client ip addr
	@echo "\nSite B Client Routes:"
	@docker-compose exec site_b_client ip route
	@echo "\nSite B Client Gateway Ping:"
	@docker-compose exec site_b_client ping -c 2 172.30.2.2 

check-iptables:
	@echo "Checking iptables rules on Site A Gateway..."
	@docker-compose exec site_a_gateway iptables -L -v -n
	@echo "\nChecking NAT rules on Site A Gateway..."
	@docker-compose exec site_a_gateway iptables -t nat -L -v -n
	@echo "\nChecking iptables rules on Site B Gateway..."
	@docker-compose exec site_b_gateway iptables -L -v -n
	@echo "\nChecking NAT rules on Site B Gateway..."
	@docker-compose exec site_b_gateway iptables -t nat -L -v -n 

check-client-logs:
	@echo "Checking Site A client logs..."
	@docker-compose logs site_a_client
	@echo "\nChecking Site B client logs..."
	@docker-compose logs site_b_client 

inject-routes:
	@echo "Injecting routes into Site A client..."
	@docker-compose exec site_a_client ip route flush table main
	@docker-compose exec site_a_client ip route add 172.30.1.0/24 dev eth0 proto kernel scope link src $$(docker-compose exec -T site_a_client ip -4 addr show eth0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
	@docker-compose exec site_a_client ip route add 172.30.2.0/24 via 172.30.1.2
	@docker-compose exec site_a_client ip route add default via 172.30.1.2
	@echo "Routes on Site A client:"
	@docker-compose exec site_a_client ip route
	@echo "\nInjecting routes into Site B client..."
	@docker-compose exec site_b_client ip route flush table main
	@docker-compose exec site_b_client ip route add 172.30.2.0/24 dev eth0 proto kernel scope link src $$(docker-compose exec -T site_b_client ip -4 addr show eth0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
	@docker-compose exec site_b_client ip route add 172.30.1.0/24 via 172.30.2.2
	@docker-compose exec site_b_client ip route add default via 172.30.2.2
	@echo "Routes on Site B client:"
	@docker-compose exec site_b_client ip route
	@echo "\nTesting gateway connectivity..."
	@echo "Site A client to gateway:"
	@docker-compose exec site_a_client ping -c 1 172.30.2.3
	@echo "Site B client to gateway:"
	@docker-compose exec site_b_client ping -c 1 172.30.1.3 

restart-all:
	@echo "Restarting entire environment..."
	@make down
	@docker network prune -f
	@make up
	@echo "Waiting for services to initialize..."
	@sleep 10
	@echo "Checking IPsec status..."
	@make status
	@echo "Checking routes..."
	@make check-routes
	@echo "Injecting routes if needed..."
	@make inject-routes
	@echo "Testing connectivity..."
	@make test-tunnel 

check-full-state:
	@echo "Checking full state of the environment..."
	@echo "\nSite A Gateway State:"
	@docker-compose exec site_a_gateway ip route
	@echo "\nSite A Gateway IPsec:"
	@docker-compose exec site_a_gateway ipsec statusall
	@echo "\nSite A Gateway iptables:"
	@docker-compose exec site_a_gateway iptables -L -v -n
	@echo "\nSite A Gateway NAT:"
	@docker-compose exec site_a_gateway iptables -t nat -L -v -n
	@echo "\nSite B Gateway State:"
	@docker-compose exec site_b_gateway ip route
	@echo "\nSite B Gateway IPsec:"
	@docker-compose exec site_b_gateway ipsec statusall
	@echo "\nSite B Gateway iptables:"
	@docker-compose exec site_b_gateway iptables -L -v -n
	@echo "\nSite B Gateway NAT:"
	@docker-compose exec site_b_gateway iptables -t nat -L -v -n 