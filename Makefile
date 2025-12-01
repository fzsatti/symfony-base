# Makefile for managing Symfony Docker containers

DOCKER_COMPOSE = docker-compose
SYMFONY_CONTAINER = symfony

up:
	$(DOCKER_COMPOSE) up -d

up-build:
	$(DOCKER_COMPOSE) up -d --build

down:
	$(DOCKER_COMPOSE) down

bash:
	$(DOCKER_COMPOSE) exec $(SYMFONY_CONTAINER) bash