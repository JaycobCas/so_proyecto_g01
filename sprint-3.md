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
