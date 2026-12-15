# EL CHAT ES DIOS

Servidor de Minecraft solo (Paper 1.21.11, Java 21) donde el mundo cambia con lo que el chat le pide a Luma.
El cerebro está en OnmiServer-Manager (`apps/mundo`, ver `docs/mundo-vivo.md`); este repo guarda solo la
configuración del servidor para poder volver atrás si un cambio sale mal.

- Se entra por `oliveerf.sbs` (SRV → `mc.oliveerf.sbs:25565`). Mismo puerto que el BungeeCord: no los dos a la vez.
- RCON en 25591 solo para `apps/mundo`; cerrado desde fuera.
- Arrancar: `start.bat`.

No van en git: mundos, logs, jars (`plugins.txt` dice cuáles), datos de plugins ni `server.properties`
(tiene la clave de RCON; `server.properties.ejemplo` es la misma sin clave).

## Volver atrás un cambio de configuración

    git log --oneline
    git checkout <commit> -- plugins/Vulcan/config.yml   # un archivo
    git revert <commit>                                  # un cambio entero
