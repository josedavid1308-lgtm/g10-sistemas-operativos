---
title: Sprint 2 - Servicios
layout: default
---

# Sprint 2 · Servicios

Video: [PEGA AQUÍ EL ENLACE DE YOUTUBE]

Código del sprint: YD10-RUGZ

![código consola](s2-codigo-consola.png)
![código gráfica](s2-codigo-grafica.png)

Scripts en el repositorio: [organizar.sh](scripts/organizar.sh) y [respaldo.sh](scripts/respaldo.sh)

## 1. Usuarios y grupo

Comandos: `groupadd proyecto`, `usermod -aG proyecto jgonzalez`, `useradd -m -G proyecto jose`, `useradd -m invitado`, `mkdir /srv/proyecto`, `chgrp proyecto /srv/proyecto`, `chmod 2770 /srv/proyecto`, `id`, `getent group proyecto`, `ls -ld /srv/proyecto`

![grupo y carpeta](s2-p1-grupo.png)
![acceso permitido](s2-p1-permitido.png)
![acceso negado](s2-p1-negado.png)

Explicación: [UNA O DOS FRASES TUYAS]

## 2. sudo y permisos

Comandos: `groups`, `sudo whoami`, `sudo ls /root` (con `jose`), `chmod 600`, `chown jose:proyecto`

![sudo permitido](s2-p2-sudo-permitido.png)
![sudo negado](s2-p2-sudo-negado.png)
![chmod](s2-p2-chmod.png)
![chown](s2-p2-chown.png)

Grupo de administradores en mi distribución: [ESCRÍBELO]

Explicación: [UNA O DOS FRASES TUYAS]

## 3. Firewall

Comandos: `systemctl enable --now firewalld`, `firewall-cmd --list-all`, `python3 -m http.server 8080`, `ss -tlnp`, `curl http://192.168.56.2:8080`, `firewall-cmd --permanent --add-port=8080/tcp`, `firewall-cmd --reload`

![estado del firewall](s2-p3-firewall-estado.png)
![servidor escuchando](s2-p3-puerto-escuchando.png)
![curl con el puerto cerrado](s2-p3-curl-cerrado.png)
![puerto abierto](s2-p3-puerto-abierto.png)
![curl con el puerto abierto](s2-p3-curl-abierto.png)

Explicación: [UNA O DOS FRASES TUYAS]

## 4. Llave SSH y actualización

Comandos: `ssh-keygen -t ed25519`, `ssh-copy-id jgonzalez@192.168.56.2`, `ssh jgonzalez@192.168.56.2`, `dnf update -y`

![llave generada](s2-p4-llave.png)
![copiar la llave](s2-p4-copiar-llave.png)
![ingreso sin contraseña](s2-p4-ssh-sin-clave.png)
![actualización](s2-p4-actualizacion.png)

Explicación: [UNA O DOS FRASES TUYAS]

## 5. Script gráfico

Archivo: [organizar.sh](scripts/organizar.sh), lanzado desde `~/.local/share/applications/miscript.desktop`

![código parte 1](s2-p5-codigo-1.png)
![código parte 2](s2-p5-codigo-2.png)
![ícono en el menú](s2-p5-icono-menu.png)
![ejecución desde el ícono](s2-p5-ejecucion-icono.png)

Explicación: [QUÉ HACE LA FUNCIÓN, EL IF Y EL CICLO]

## 6. Script de consola

Archivo: [respaldo.sh](scripts/respaldo.sh)

![código](s2-p6-codigo.png)
![caso que funciona](s2-p6-funciona.png)
![caso que falla](s2-p6-falla.png)

Explicación: [QUÉ VALIDA Y QUÉ CÓDIGOS DE SALIDA USA]

## 7. Procesos

Comandos: `ps -ef`, `pstree`, `pgrep -l sshd`, `top`, `nice -n 10`, `renice -n 15`, `kill`, `pkill`, `cat /proc/$$/status`, `python3 zombi.py`

![estados R, S, T y Z](s2-p7-estados.png)
![ps, pstree y pgrep](s2-p7-ps-pstree.png)
![top](s2-p7-top.png)
![nice](s2-p7-nice.png)
![renice](s2-p7-renice.png)
![kill y pkill](s2-p7-kill.png)
![/proc](s2-p7-proc.png)

Explicación: [QUÉ ES CADA ESTADO Y POR QUÉ HAY UN ZOMBI]

## 8. Docker Engine

Comandos: `dnf config-manager --add-repo ...`, `dnf install docker-ce ...`, `systemctl enable --now docker`, `usermod -aG docker jgonzalez`, `docker version`, `docker run hello-world`, `docker info`, `df -h /var/lib/docker`

![versión y servicio](s2-p8-version.png)
![grupo docker](s2-p8-grupo.png)
![docker version](s2-p8-docker-version.png)
![hello-world](s2-p8-hello.png)
![dónde guarda los datos](s2-p8-datos.png)

Por qué el grupo `docker` equivale a ser administrador: [ESCRÍBELO CON TUS PALABRAS]

Explicación: [UNA O DOS FRASES TUYAS]

## Declaración de uso de IA

Usé IA para entender errores, aprender comandos y corregir y comentar los dos scripts. Las capturas y las pruebas las hice yo.
