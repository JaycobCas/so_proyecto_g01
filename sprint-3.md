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
**![captura 1](img/sprint-3/cap1_dockerfile.png)**

### Captura 2: Construcción de la imagen (`docker build`) y listado con `docker images` (con prompt y `date`)
**![captura 2](img/sprint-3/cap2_instalacion_docker.png)**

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
**![captura 3](img/sprint-3/cap3_docker_run.png)**

### Captura 4: Ejecución de `docker stop`, `inspect` y `rm` (con prompt y `date`)
**![captura 4](img/sprint-3/cap4_docker_inspect.png)**

---

## 3. Docker Hub (`g01-consola` - Debian)

### ¿Qué hicimos?
Etiquetamos nuestra imagen local bajo el formato `usuario/nombre:versión`, la publicamos en un repositorio público de Docker Hub mediante `docker push`, eliminamos la imagen local con `docker rmi` y comprobamos su descarga remota con `docker pull`. Además, redactamos el `README` en Docker Hub especificando el nombre del grupo, la distribución base (`Ubuntu`), las herramientas instaladas (`git`, `curl`, `nano`, `build-essential`) y el comando `docker run` para utilizarla.

- **URL pública de la imagen en Docker Hub:** `https://hub.docker.com/r/alejandroaguirreminotta/g01-ubuntu`

### Comandos ejecutados
```bash
date
docker login
docker tag g01-ubuntu:1.0 [alejandroaguirreminotta]/g01-ubuntu:1.0
docker push [alejandroaguirreminotta]/g01-ubuntu:1.0
docker rmi [alejandroaguirreminotta]/g01-ubuntu:1.0
docker pull [alejandroaguirreminotta]/g01-ubuntu:1.0
```

### Captura 5: Subida de la imagen (`docker push`) terminada (con prompt y `date`)
**![captura 5](img/sprint-3/cap5_docker_push.png)**

### Captura 6: Página pública del repositorio en Docker Hub con la URL visible
**![captura 6](img/sprint-3/cap6_dockerhub.png)**

### Captura 7: Eliminación local (`docker rmi`) y descarga desde Docker Hub (`docker pull`)
**![captura 7](img/sprint-3/cap7_docker_pull.png)**

### Captura 8: `README` de la imagen en Docker Hub con las especificaciones del grupo
**![captura 8](img/sprint-3/cap8_readme_docker.jpeg)**

---

## 4. Kubernetes (`g01-consola` - Debian con 3 GB de RAM)

### ¿Qué hicimos?
Aumentamos la memoria RAM de `g01-consola` a 3 GB en VirtualBox, instalamos Minikube y lo iniciamos con nuestro usuario normal (sin `sudo` ni `root`) usando el controlador de Docker (`minikube start --driver=docker`). Desplegamos un `Deployment` con 2 réplicas de nuestra imagen pública de Docker Hub incluyendo `command: ["sleep", "infinity"]` para mantener activos los contenedores, verificamos las herramientas y el usuario sin privilegios dentro de un pod, escalamos a 4 réplicas y comprobamos la autorreparación al eliminar un pod.

- **Archivo YAML en el repositorio:** [`k8s/deployment.yaml`](k8s/deployment.yaml)

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: g01-deployment
spec:
  replicas: 2
  selector:
    matchLabels:
      app: g01
  template:
    metadata:
      labels:
        app: g01
    spec:
      containers:
      - name: g01-ubuntu
        image: [user dockerhub]/g01-ubuntu:1.0
        command: ["sleep", "infinity"]
```

### Comandos ejecutados
```bash
date
minikube start --driver=docker
kubectl get nodes
kubectl apply -f deployment.yaml
kubectl get pods -o wide
kubectl exec -it g01-deployment-68d78c6b45-4s9mt -- bash
# Dentro del pod:
git --version
whoami
exit
kubectl scale deployment g01-deployment --replicas=4
kubectl get pods
kubectl delete pod g01-deployment-68d78c6b45-89sbt
kubectl get pods
```

### Captura 9: Nodo activo (`kubectl get nodes` en estado `Ready`)
**![captura 9](img/sprint-3/cap9_get_nodes.png)**

### Captura 10: Archivo `deployment.yaml` en el repositorio y `kubectl get pods -o wide` con 2 réplicas
**![captura 10](img/sprint-3/cap10_get_pods.png)**

### Captura 11: Ejecución de `git --version` y `whoami` (`estudiante`) dentro del pod
**![captura 11](img/sprint-3/cap11_git_version.png)**

### Captura 12: Escalado a 4 réplicas, eliminación de un pod y recreación automática (`kubectl get pods`)
**![captura 12](img/sprint-3/cap12_escalado_pods.png)**

### ¿Quién recrea el pod borrado?
El controlador del **`Deployment`** a través de su **`ReplicaSet`** asociado. El `ReplicaSet` monitorea continuamente el estado del clúster para garantizar que siempre existan exactamente 4 réplicas activas; al detectar que un pod fue eliminado y solo quedan 3, crea automáticamente uno nuevo para restaurar el estado deseado.

---

## 5. Sitio web completo (`GitHub Pages`)

### ¿Qué hicimos?
Completamos y verificamos la publicación del sitio web oficial del Grupo 01 en GitHub Pages (`lang: es`), accesible públicamente sin iniciar sesión y enlazado con el repositorio de GitHub. El sitio integra la portada con el objetivo y los integrantes, las distribuciones elegidas con su ficha de verificación, las páginas de los Sprints 0, 1, 2 y 3, el cuadro comparativo de las distribuciones, las conclusiones individuales y la declaración de uso de inteligencia artificial.

- **Verificaciones del sitio completo:**
  - [x] Portada (`index.md`) con objetivo, integrantes y responsabilidades.
  - [x] Distribuciones elegidas y ficha de verificación (`plan/ficha-version.md`).
  - [x] Páginas documentadas de los Sprints 0, 1, 2 y 3.
  - [x] Cuadro comparativo de instaladores y comandos de nuestras distribuciones (mínimo 6 filas).
  - [x] Conclusiones individuales (Jaycob, Nicolás y Alejandro).
  - [x] Declaración de uso de inteligencia artificial y enlace al repositorio.

---

## Código del sprint

Guardamos el código de verificación publicado en el campus 48 horas antes del cierre en el home del usuario principal de ambas VMs y lo mostramos con `date` en el video[enlaceeeee].

```bash
echo "CODIGO-SPRINT-3" > ~/codigo_sprint3.txt
cat ~/codigo_sprint3.txt
date
```

---

## Video del sprint (5 minutos)

> **Enlace al video en YouTube:** **[https://youtu.be/mbrBeJhZQpo]** *(Máximo 5 minutos, pantalla continua, cara y nombre de cada integrante en los primeros 10 segundos)*

---

## Lo que hizo cada integrante en este sprint

| Integrante | Qué hizo | Commits |
|---|---|---|
| Jaycob | Estructuró `sprint-3.md`, completó los requisitos del sitio web (cuadro comparativo, conclusiones, declaración IA), integró evidencias y subió el video. | 2 |
| Nicolás | Ajustó la RAM de `g01-consola` a 3 GB, instaló Minikube y desplegó/escaló los pods en Kubernetes (`k8s/deployment.yaml`). | 2 |
| Alejandro | Escribió el `Dockerfile` basado en Ubuntu (`docker/Dockerfile`), probó el ciclo de vida del contenedor y publicó la imagen en Docker Hub. | 2 |

<link rel="stylesheet" href="//cdn.jsdelivr.net/npm/viewerjs@1.11.6/dist/viewer.min.css">
<script src="//cdn.jsdelivr.net/npm/viewerjs@1.11.6/dist/viewer.min.js"></script>
<script>
  document.addEventListener("DOMContentLoaded", function() {
    new Viewer(document.body, {
      toolbar: true,
      navbar: false,
      title: false,
      zoomRatio: 0.25
    });
  });
</script>
