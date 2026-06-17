.PHONY: help up down test-all lint-all build-all deploy-staging deploy-prod

help:
	@echo "Commandes disponibles :"
	@echo "  make up              - Démarre toute la stack"
	@echo "  make down            - Arrête toute la stack"
	@echo "  make test-all        - Lance tous les tests"
	@echo "  make lint-all        - Lint tous les services"
	@echo "  make build-all       - Build toutes les images Docker"
	@echo "  make deploy-staging  - Déploie sur le VPS staging"
	@echo "  make deploy-prod     - Déploie sur le VPS production"

up:
	docker compose up --build -d

down:
	docker compose down -v

test-all:
	@echo "Tests à implémenter par service"
	# cd services/orchestrator && npm test
	# cd services/mind && pytest
	# cd services/scribe && pytest
	# cd services/forge && ./mvnw test
	# cd services/sentinel && cargo test
	# cd services/front && npm test

lint-all:
	@echo "Lint à implémenter par service"

build-all:
	@for service in orchestrator scribe forge sentinel mind front; do \
		docker build -t syndicate-nexus/$$service:latest ./services/$$service; \
	done

deploy-staging:
	@echo "Déploiement staging via SSH + Docker Compose"

deploy-prod:
	@echo "Déploiement production via SSH + Docker Compose"
