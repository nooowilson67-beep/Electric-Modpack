# Electric — modpack 1.21.1 NeoForge

Repositorio de distribución del modpack Electric mediante Packwiz y PackUpdater.

## Estado

**Preparación inicial — todavía no distribuir a jugadores.** Hay 157 manifiestos Packwiz listos, pero quedan 12 JAR del perfil sin metadatos de descarga verificados y falta auditar los campos `side` cliente/servidor. No se publican binarios `.jar` en este repositorio.

## Base

- Minecraft 1.21.1
- NeoForge 21.1.264
- Packwiz 1.1.0
- PackUpdater 1.7.0

## Actualización automática

`config/packupdater.properties` apunta al manifiesto `pack.toml` de este repositorio. PackUpdater consulta ese manifiesto antes de cargar los mods, descarga los cambios y valida los archivos con hashes Packwiz.

URL del manifiesto:

`https://raw.githubusercontent.com/nooowilson67-beep/Electric-Modpack/main/pack.toml`

## Estructura

- `pack.toml`, `index.toml`: manifiesto e índice Packwiz.
- `mods/*.pw.toml`: metadatos y fuentes de descarga; los JAR no se versionan.
- `config/`: configuración compartida del pack.
- `resourcepacks/`: paquetes de recursos del perfil.

## Mantenimiento

Desde esta carpeta, después de resolver y añadir metadatos de los mods:

```powershell
packwiz refresh
git add -A
git commit -m "Update Electric modpack"
git push
```

No cambiar Minecraft/NeoForge sin probarlo primero en el cliente y el servidor.
