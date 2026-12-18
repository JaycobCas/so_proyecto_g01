# Proyecto Final - Sistemas Operativos (2026-2)
**Universidad del Valle - Sede Yumbo - Grupo 01**

## Objetivo del proyecto
Implementar y administrar dos máquinas virtuales Linux en VirtualBox (`g01-grafica` con Kubuntu y `g01-consola` con Debian), gestionar usuarios, seguridad, procesos y servicios, publicar una imagen propia basada en Ubuntu en Docker Hub y desplegarla en un clúster de Kubernetes (Minikube), documentando todo el proceso en este sitio web.

## Integrantes y roles (Grupo 01)

| Integrante | Rol asignado | Responsabilidades principales |
|---|---|---|
| **Jaycob** | Coordinación, repositorio, sitio web y videos | Administración del repositorio público, configuración de GitHub Pages, estructuración del sitio web, integración de evidencias y entregas en campus. |
| **Nicolás** | Máquinas virtuales, red, seguridad y usuarios | Instalación de `g01-grafica` y `g01-consola` con particionado manual, configuración de red (NAT + Solo-anfitrión), SSH, instantáneas, usuarios, permisos y firewall. |
| **Alejandro** | Scripts, procesos, Docker y Kubernetes | Desarrollo de scripts en Bash, gestión de procesos (`zombi.py`), instalación de Docker Engine, creación de `Dockerfile` (Ubuntu) y despliegue en Minikube. |

## Distribuciones asignadas

* **VM Gráfica (`g01-grafica`):** Kubuntu
* **VM Consola (`g01-consola`):** Debian
* **Imagen base Dockerfile:** Ubuntu

---

## Navegación del proyecto

* 📋 [Plan de trabajo del grupo](plan/plan-de-trabajo.md)
* 🔍 [Ficha de verificación de versiones](plan/ficha-de-version.md)
* 🚀 **[Sprint 1 · Montaje de VMs, Red, SSH e Instantáneas](sprint-1.md)**
* 💻 **[Sprint 2 · Servicios](sprint-2.md)**
* 🌠 **[Sprint 3 · Cierre](sprint-3.md)**
* 🔗 [Repositorio oficial en GitHub](https://github.com/JaycobCas/so_proyecto_g01.git)

---

## Cuadro comparativo de distribuciones (Kubuntu vs. Debian)

| Característica | Kubuntu (`g01-grafica`) | Debian (`g01-consola`) |
|---|---|---|
| **Instalador del sistema** | Calamares (interfaz gráfica asistida) | Debian Installer (modo texto / ncurses en consola) |
| **Herramienta de particionado** | Particionado manual integrado en Calamares (gestor visual) | Partman (particionado manual en modo texto durante la instalación) |
| **Instalar y actualizar paquetes** | `sudo apt update && sudo apt upgrade` / `sudo apt install <paquete>` | `sudo apt update && sudo apt upgrade` / `sudo apt install <paquete>` |
| **Firewall por defecto** | UFW (`sudo ufw enable`, `sudo ufw allow 22`) | `nftables` / `iptables` (o UFW instalable mediante `apt`) |
| **Grupo de administradores** | `sudo` | `sudo` |
| **Iniciar y detener servicios** | `sudo systemctl start <servicio>` / `sudo systemctl stop <servicio>` | `sudo systemctl start <servicio>` / `sudo systemctl stop <servicio>` |

---

## Conclusiones

* **Jaycob:** En el proyecto aprendí a usar diferentes herramientas que me llevaron a cummplir a cavalidad con los objetivos que en la actividad se plantearon, aprendí a manejar de manera adecuada por ejmplo GitHub y otras herramientas esenciales. Además pues aprendí a ser tolerante con los tiempos de trabajo de mis compañeros, que no siempre se trabaja al mismno ritmo, una dificuktad la tuve al inicio cuando creía que iba a ser muy complicado el realizar el trabajo y si resultó tener su nivel de complejidad pero logré realizar todo de manera correcta, suamado a esto también fue una dificultad el ponerme de acuerdo con mis compañeros para grabar los videos, si volviese a empezar sería coordinar mejor el proceso de entrega y/o distribución de lo que le corresponde a cada uno de nosotros.
* **Nicolás:**  Logré comprender e interactuar con las herramientas de virtualización y redes en Linux, ayudando a mi proceso de aprendizaje por medio de guías, videos y asistencia de IA, lo cual me permitió consolidar mis conocimientos en estos temas. Una dificultad que tuve fue la instalación de Minikube y la configuración de Kubernetes, ya que no estaba familiarizado con estos conceptos, pero logré solucionarlo siguiendo la documentación oficial y buscando ejemplos prácticos en línea. Si tuviera que hacerlo de nuevo, dedicaría más tiempo a estudiar Kubernetes antes de la implementación para tener una comprensión más profunda desde el inicio.
* **Alejandro:** Durante el proceso del proyecto aprendí sobre la automatización de tareas con scripts en Bash usando validaciones y códigos de salida, a como construir y publicar imágenes en docker usando un usuario sin privilegios y a entender como Kubernetes mantiene los contenedores activos mediante replicas. Una dificultad con la que me encontré fue que nuestra imagen de consola se cerraba al iniciarla en Kubernetes por no tener un servicio corriendo lo cual se soluciono agregando el comando `command: ["sleep", "infinity]"` en el YAML para poder inspeccionar y escalar los pods. Si tuviera la posibilidad de rehacerlo o cambiar cosas definitivamente seria estudiar mas sobre Docker en general y tener una mejor organización del tiempo.

---

## Declaración de uso de inteligencia artificial

Para el desarrollo de este proyecto utilizamos inteligencia artificial (Gemini) como herramienta de apoyo para comprender conceptos de sistemas operativos, aclarar dudas sobre comandos de Linux, Docker y Kubernetes, y estructurar las plantillas Markdown del sitio web en GitHub Pages. Todas las instalaciones, configuraciones en máquinas virtuales, scripts, pruebas, capturas de pantalla y videos fueron ejecutados y verificados directamente por los integrantes del Grupo 01.

---

## Enlace al repositorio

* **Repositorio oficial en GitHub:** [Ver código y archivos del Grupo 01](https://github.com/JaycobCas/so_proyecto_g01.git)
