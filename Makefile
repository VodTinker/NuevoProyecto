.PHONY: help up down shell logs stop restart clean ps

help:
	@echo "Comandos disponibles:"
	@echo "  make up       - Levanta el contenedor en segundo plano"
	@echo "  make down     - Para y elimina los contenedores"
	@echo "  make shell    - Abre una shell interactiva en el contenedor"
	@echo "  make logs     - Muestra los logs en tiempo real"
	@echo "  make stop     - Detiene el contenedor"
	@echo "  make restart  - Reinicia el contenedor"
	@echo "  make ps       - Lista los contenedores activos"
	@echo "  make clean    - Elimina contenedores y volúmenes"

up:
	docker-compose up -d
	@echo "✓ Contenedor levantado"

down:
	docker-compose down
	@echo "✓ Contenedores detenidos"

shell:
	docker-compose exec ubuntu bash

logs:
	docker-compose logs -f

stop:
	docker-compose stop
	@echo "✓ Contenedor detenido"

restart:
	docker-compose restart
	@echo "✓ Contenedor reiniciado"

ps:
	docker-compose ps

clean:
	docker-compose down -v
	@echo "✓ Limpieza completa"
