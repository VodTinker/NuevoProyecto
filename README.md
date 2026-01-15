# Ubuntu con Docker Compose

Archivo mínimo para ejecutar un contenedor Ubuntu interactivo.

Comandos rápidos:

```bash
# Levantar el servicio en segundo plano
docker-compose up -d

# Abrir una shell interactiva en el contenedor
docker-compose exec ubuntu bash

# Levantar y entrar en modo interactivo (si no está en segundo plano)
docker-compose run --rm ubuntu bash

# Parar y eliminar contenedores
docker-compose down
```

Los datos persistentes se montan en la carpeta `./data` del proyecto.

Hasta luego
