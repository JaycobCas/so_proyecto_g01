# Sprint 3 · Cierre (Docker, Docker Hub, Kubernetes y Sitio Web)

[⬅ Volver a la portada](index.md)

- **Qué se entrega en este sprint (5 puntos):** `Dockerfile`, contenedor, Docker Hub, Kubernetes y sitio web completo.
- **Requisitos adicionales:** Video de máximo 5 minutos, 2 commits por integrante, `codigo_sprint3.txt` en el home del usuario principal de ambas VMs, `Dockerfile` y YAML en el repositorio, e imagen pública en Docker Hub.

---

## 1. `Dockerfile` (`g01-consola` - Debian)

### ¿Qué hicimos?
Partimos de la imagen base asignada al Grupo 01 (**Ubuntu**). Utilizando su gestor de paquetes (`apt`), instalamos `git`, `curl`, un editor de texto (`nano`) y un compilador (`build-essential`), y creamos un usuario sin permisos de administrador (`estudiante`). Cada instrucción del `Dockerfile` está debidamente comentada y almacenada en el repositorio.

- **Archivo en el repositorio:** [`docker/Dockerfile`](docker/Dockerfile)

```dockerfile
# Imagen base oficial de Ubuntu asignada al Grupo 01
FROM ubuntu:24.04

# Evitar preguntas interactivas durante la instalación de paquetes
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar repositorios e instalar git, curl, editor (nano) y compilador (build-essential)
RUN apt-get update && apt-get install -y \
    git \
    curl \
    nano \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Crear un usuario sin permisos de administrador
RUN useradd -m -s /bin/bash estudiante

# Cambiar al usuario sin privilegios para ejecutar el contenedor
USER estudiante
WORKDIR /home/estudiante

# Comando por defecto al iniciar el contenedor
CMD ["bash"]
```

### Comandos ejecutados
```bash
date
docker build -t g01-ubuntu:1.0 .
docker images
```

### Captura 1: Archivo `Dockerfile` alojado en el repositorio
**[PEGAR CAP 1]**

### Captura 2: Construcción de la imagen (`docker build`) y listado con `docker images` (con prompt y `date`)
**[PEGAR CAP 2]**

---

## 2. Contenedor (`g01-consola` - Debian)

### ¿Qué hicimos?
Ejecutamos un contenedor interactivo basado en nuestra imagen `g01-ubuntu:1.0` y demostramos su gestión completa utilizando los siete comandos exigidos (`run`, `ps`, `exec`, `logs`, `stop`, `rm` e `inspect`), verificando su ejecución y configuración interna.

| Comando | Qué hace |
|---|---|
| `docker run -dit --name g01-cont g01-ubuntu:1.0` | Crea e inicia el contenedor en segundo plano con terminal interactiva. |
| `docker ps -a` | Lista todos los contenedores del sistema, tanto activos como detenidos. |
| `docker exec -it g01-cont bash` | Abre una sesión de terminal interactiva dentro del contenedor en ejecución. |
| `docker logs g01-cont` | Muestra los registros de salida estándar generados por el contenedor. |
| `docker stop g01-cont` | Detiene de forma controlada el contenedor en ejecución. |
| `docker inspect g01-cont` | Muestra en formato JSON la configuración detallada del contenedor (red, usuario, rutas). |
| `docker rm g01-cont` | Elimina el contenedor una vez detenido. |

### Captura 3: Ejecución de `docker run`, `ps -a`, `exec` y `logs` (con prompt y `date`)
**[PEGAR CAP 3]**

### Captura 4: Ejecución de `docker stop`, `inspect` y `rm` (con prompt y `date`)
**[PEGAR CAP 4]**

---

## 3. Docker Hub (`g01-consola` - Debian)

### ¿Qué hicimos?
Etiquetamos nuestra imagen local bajo el formato `usuario/nombre:versión`, la publicamos en un repositorio público de Docker Hub mediante `docker push`, eliminamos la imagen local con `docker rmi` y comprobamos su descarga remota con `docker pull`. Además, redactamos el `README` en Docker Hub especificando el nombre del grupo, la distribución base (`Ubuntu`), las herramientas instaladas (`git`, `curl`, `nano`, `build-essential`) y el comando `docker run` para utilizarla.

- **URL pública de la imagen en Docker Hub:** `https://hub.docker.com/r/[aca pongan su user de docker ]/g01-ubuntu`

### Comandos ejecutados
```bash
date
docker login
docker tag g01-ubuntu:1.0 [user dockerhub]/g01-ubuntu:1.0
docker push [user dockerhub]/g01-ubuntu:1.0
docker rmi [user dockerhub]/g01-ubuntu:1.0
docker pull [user dockerhub]/g01-ubuntu:1.0
```

### Captura 5: Subida de la imagen (`docker push`) terminada (con prompt y `date`)
**[PEGAR CAP 5]**

### Captura 6: Página pública del repositorio en Docker Hub con la URL visible
**[PEGAR CAP 6]**

### Captura 7: Eliminación local (`docker rmi`) y descarga desde Docker Hub (`docker pull`)
**[PEGAR CAP 7]**

### Captura 8: `README` de la imagen en Docker Hub con las especificaciones del grupo
**[PEGAR CAP 8]**
