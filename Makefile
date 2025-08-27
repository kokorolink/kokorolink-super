INFRA = docker compose -f docker-compose.yml
DEV   = docker compose -f docker-compose.yml -f docker-compose.override.yml
PROD  = docker compose -f docker-compose.yml -f compose.prod.yml

infra:
	$(INFRA) up -d

infra-down:
	$(INFRA) down

dev:
	$(DEV) up

dev-down:
	$(DEV) down

prod:
	$(PROD) up -d

prod-down:
	$(PROD) down

logs:
	docker compose logs -f --tail=200
