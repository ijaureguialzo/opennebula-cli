#!make

ifneq (,$(wildcard ./.env))
    include .env
    export
else
$(error No se encuentra el fichero .env)
endif

help: _header
	${info }
	@echo Opciones:
	@echo --------------------------------
	@echo build
	@echo workspace
	@echo --------------------------------

_header:
	@echo --------------
	@echo OpenNebula CLI
	@echo --------------

build:
	@docker compose build --pull

workspace:
	@docker compose run --rm opennebula-cli /bin/bash
