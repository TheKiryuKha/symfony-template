USER_ID=${shell id -u}

DC = @USER_ID=$(USER_ID) docker compose
DC_EXEC = $(DC) exec {SERVICE_NAME}

.PHONY: init

init: down build up update-app ## Initialize Environment

build: ## Build services
	$(DC) build

up:
	$(DC) up -d

down: ## Stop and remove containers and volumes
	$(DC) down -v 

console: ## Login in console 
	$(DC_EXEC) /bin/sh

logs: ## Show logs
	$(DC) logs --tail=100 -f

update-app:
	$(DC_EXEC) composer install

verify:
	@curl -i http://localhost:8080/api/health

fix:
	$(DC_EXEC) ./vendor/bin/php-cs-fixer fix
	$(DC_EXEC) ./vendor/bin/rector

lint:
	$(DC_EXEC) ./vendor/bin/php-cs-fixer fix --dry-run
	$(DC_EXEC) ./vendor/bin/rector --dry-run

phpstan:
	$(DC_EXEC) ./vendor/bin/phpstan analyse

test:
	$(DC_EXEC) ./vendor/bin/phpunit

cq: lint test phpstan 
