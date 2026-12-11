# Sprint 2 · Servicios

[⬅ Volver a la portada](index.md)

## 1. Usuarios y grupo (`g01-consola` - Debian)

### ¿Qué hicimos?
Creamos un usuario en Debian para cada integrante del grupo (`jaycob`, `nicolas` y `alejandro`), creamos el grupo `proyecto` y configuramos la carpeta `/srv/proyecto` para que solo los miembros del grupo puedan leer y escribir.

### Comandos ejecutados
```bash
date
id nicolas
getent group proyecto
ls -ld /srv/proyecto
```
### Captura 1: Verificación de usuarios, grupo `proyecto` y permisos en `/srv/proyecto`
**![captura 1](img/sprint-2/cap1_usuarios_grupo.png)**

### ¿Qué significa?
Muestra que los usuarios pertenecen al grupo `proyecto` y que la carpeta `/srv/proyecto` tiene permisos `drwxrws---` (acceso total para el dueño y el grupo, denegado para los demás).

---

## 2. `sudo` y permisos (`g01-consola` - Debian)

### ¿Qué hicimos?
Configuramos un usuario con privilegios administrativos (`sudo`) y otro sin privilegios, verificando la denegación de permisos. Aplicamos cambios de propietario con `chown` y permisos con `chmod`. En Debian, el grupo de administradores es `sudo`.

### Comandos ejecutados
```bash
date
sudo chown nicolas:proyecto /srv/proyecto/archivo.txt
sudo chmod 770 /srv/proyecto/archivo.txt
ls -l /srv/proyecto/archivo.txt
```
### Captura 2: Pruebas de sudo permitido/negado, chown y chmod
**![Captura 2](img/sprint-2/cap2_permiso_denegado.png)**

### ¿Qué significa?
Demuestra el control de privilegios en Debian mediante el grupo sudo y la restricción de lectura/escritura con chown y chmod.

---

## 3. Firewall (`g01-consola` y `g01-grafica`)

### ¿Qué hicimos?
Activamos el firewall en `g01-consola` permitiendo únicamente SSH y bloqueando el resto. Levantamos un servidor web en el puerto `8080`, verificamos que `curl` desde `g01-grafica` fallara con el puerto cerrado, abrimos el `8080` y comprobamos que respondiera correctamente.

### Comandos ejecutados
```bash
date
curl -I http://192.168.56.10:8080
```

### Captura 3: Estado del firewall y pruebas curl antes y después de abrir el puerto 8080
**![Captura 3](img/sprint-2/cap3_firewall_curl.png)**

### ¿Qué significa?
El firewall filtra el tráfico entrante por defecto, rechazando la conexión al puerto 8080 hasta que se habilita explícitamente su regla de acceso.

---

## 4. Llave SSH y actualización (`g01-grafica` → `g01-consola`)

### ¿Qué hicimos?
Generamos un par de llaves criptográficas SSH en la VM gráfica (`g01-grafica`), copiamos la llave pública hacia `g01-consola` para ingresar sin contraseña y ejecutamos la actualización completa del sistema en Debian.

### Comandos ejecutados
```bash
date
ssh-keygen -t ed25519
ssh-copy-id nicolas@192.168.56.10
ssh nicolas@192.168.56.10
sudo apt update && sudo apt upgrade -y
```
### Captura 4: Ingreso por SSH sin contraseña y actualización del sistema terminada
**![Captura 4.1](img/sprint-2/cap4.1_ingreso_llave.png)**
**![Captura 4.2](img/sprint-2/cap4.2_actualizacion_terminada.png)**

### ¿Qué significa?
La autenticación por llave pública permite conexiones remotas seguras sin digitar contraseña en cada sesión, y el sistema Debian queda actualizado con los últimos parches de seguridad.

---

## 5. Script gráfico (`g01-grafica` - Kubuntu)

### ¿Qué hicimos?
Desarrollamos un script en Bash que realiza una tarea de gestión de archivos incluyendo una función, una estructura condicional `if`, un ciclo y comentarios explicativos. Configuramos su lanzador `.desktop` con ícono en `~/.local/share/applications/` para ejecutarlo directamente desde el entorno gráfico de Kubuntu.

- **Código en el repositorio:** [`scripts/script_grafico.sh`](scripts/script_grafico.sh)

### Comandos ejecutados
```bash
date
chmod +x ~/script_grafico.sh
cat ~/.local/share/applications/miscript.desktop
```

### Captura 5: Ejecución del script gráfico desde su lanzador .desktop con ícono
**![Captura 5](img/sprint-2/cap5_script_grafico.png)**

### ¿Qué significa?
El archivo .desktop con Terminal=true permite integrar scripts de Bash en el menú de aplicaciones de KDE Plasma para ejecutarlos de forma visual y mantener la terminal abierta mostrando su resultado.

---

## 6. Script de consola (`g01-consola` - Debian)

### ¿Qué hicimos?
Programamos un script en Bash para consola que recibe un argumento por línea de comandos (por ejemplo, la ruta de respaldo de `/srv/proyecto`), incluye validaciones de entrada, muestra mensajes claros al usuario y retorna un código de salida distinto de cero (`exit 1`) cuando ocurre un error.

- **Código en el repositorio:** [`scripts/script_consola.sh`](scripts/script_consola.sh)

### Comandos ejecutados
```bash
date
chmod +x ~/script_consola.sh
# Caso exitoso:
./script_consola.sh /srv/proyecto
echo $?
# Caso fallido (sin argumento o ruta inexistente):
./script_consola.sh /ruta/inexistente
echo $?
```

### Captura 6: Ejecución exitosa ($? = 0) y ejecución fallida ($? != 0) del script de consola
**![Captura 6](img/sprint-2/cap6_script_consola.png)**

### ¿Qué significa?
La verificación mediante códigos de salida ($?) demuestra que el script distingue entre una ejecución exitosa (0) y una falla de validación (1), buena práctica esencial para automatizar tareas en Linux.

---

## 7. Procesos (`g01-consola` - Debian)

### ¿Qué hicimos?
Monitoreamos y gestionamos procesos en `g01-consola` usando `ps`, `htop` (o `top`), `pstree` y `pgrep`; ajustamos prioridades con `nice` y `renice`; finalizamos procesos con `kill` y `pkill`; exploramos el sistema de archivos virtual `/proc` y ejecutamos el script en Python `zombi.py` para observar procesos en los estados `R` (en ejecución), `S` (suspendido), `T` (detenido) y `Z` (zombi).

### Comandos ejecutados
```bash
date
ps -eo pid,ppid,stat,comm
pstree
pgrep python3
nice -n 10 sleep 100 &
renice -n 15 -p [PID]
kill -STOP [PID]
kill -CONT [PID]
kill [PID]
ls /proc/[PID]
python3 zombi.py
```

### Captura 7: Gestión de procesos, lectura de `/proc` y estados `R`, `S`, `T` y `Z` (`zombi.py`)
**![Captura 7](img/sprint-2/cap7_proceso_zombie.png)**

### ¿Qué significa?
La salida de `ps` muestra el ciclo de vida y los distintos estados de los procesos en el kernel de Linux; en particular, el proceso hijo creado por `zombi.py` aparece en estado `Z` porque finaliza su ejecución (`os._exit(0)`) mientras el proceso padre sigue activo sin recolectar su estado de salida mediante `wait()`.

---

## 8. Docker Engine (`g01-consola` - Debian)

### ¿Qué hicimos?
Instalamos Docker Engine en Debian siguiendo la documentación oficial (`apt`), agregamos el usuario principal al grupo `docker` para ejecutar contenedores sin `sudo`, habilitamos el servicio con `systemctl`, ejecutamos el contenedor `hello-world` y verificamos el directorio raíz donde Docker almacena sus datos (`/var/lib/docker`).

> **Nota técnica:** Pertenecer al grupo `docker` permite ejecutar comandos sin `sudo`, pero concede privilegios equivalentes a `root` en el sistema anfitrión, por lo que en este proyecto se utiliza únicamente para la práctica y no como una medida de seguridad o aislamiento de privilegios.

### Comandos ejecutados
```bash
date
sudo usermod -aG docker $USER
docker version
docker run hello-world
docker info | grep "Docker Root Dir"
df -h /var/lib/docker
```

### Captura 8: `docker version`, `hello-world`, `Docker Root Dir` y espacio en `/var/lib/docker`
**![Captura 8.1](img/sprint-2/cap8.1_docker_version.png)**
**![Captura 8.2](img/sprint-2/cap8.2_docker_info.png)**

### ¿Qué significa?
Docker Engine queda activo como servicio del sistema en `g01-consola` y guarda sus imágenes y contenedores en `/var/lib/docker`, aprovechando los 12.9 GB asignados a la partición `/var` en el Sprint 1.

---

## Código del sprint

Guardamos el código de verificación publicado en el campus en el home del usuario principal de ambas VMs y lo mostramos con `date` en el video.

```bash
echo "CODIGO-SPRINT-2" > ~/codigo_sprint2.txt
cat ~/codigo_sprint2.txt
date
```

---

## Video del sprint (4 minutos)

> **Enlace al video en YouTube: (https://youtu.be/HXocOWyQ8Vo)** 

---

## Lo que hizo cada integrante en este sprint

| Integrante | Qué hizo | Commits |
|---|---|---|
| Jaycob | Estructuró la página `sprint-2.md`, actualizó `index.md`, integró las evidencias y subió el video del sprint. | 2 |
| Nicolás | Configuró usuarios, grupo `proyecto`, permisos `/srv/proyecto`, `sudo`, firewall (puerto 8080), llave SSH y actualización en Debian. | 2 |
| Alejandro | Desarrolló los scripts gráfico y de consola en `scripts/`, realizó las pruebas de procesos (`zombi.py`) e instaló Docker Engine. | 2 |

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
