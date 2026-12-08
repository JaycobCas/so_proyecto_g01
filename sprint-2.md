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
