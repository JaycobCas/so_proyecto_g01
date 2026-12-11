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
