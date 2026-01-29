.PHONY: up down status clean setup

setup:
	chmod +x setup.sh
	./setup.sh

up: clean setup
	docker-compose up -d

down:
	docker-compose down

status:
	docker-compose ps
	@echo "\nTesting connectivity from Router A to Router C:"
	@docker exec router_a ping -c 2 172.16.2.3 || true
	@echo "\nTesting connectivity from Router D to Router E:"
	@docker exec router_d ping -c 2 172.16.4.3 || true
	@echo "\nTesting traceroute from Router A to Router C:"
	@docker exec router_a traceroute 172.16.2.3 || true

clean:
	docker-compose down -v
	rm -rf configs/ 

debug:
	@echo "\nChecking Router A routes:"
	@docker exec router_a vtysh -c "show ip route"
	@echo "\nChecking Router B routes:"
	@docker exec router_b vtysh -c "show ip route" 

logs:
	@for router in router_a router_b router_c router_d router_e; do \
		echo "\nLogs for $$router:"; \
		docker logs $$router; \
	done 