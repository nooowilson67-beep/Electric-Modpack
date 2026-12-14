# Electric — cliente Minecraft 1.21.1 NeoForge

Repositorio Packwiz para distribuir el perfil cliente de **Electric** y sincronizar sus cambios mediante **PackUpdater 1.7.0**.

## Compatibilidad

- Minecraft 1.21.1
- NeoForge 21.1.264
- Packwiz format 1.1.0
- PackUpdater 1.7.0

## Actualizaciones

PackUpdater está declarado en `mods/packupdater.pw.toml` y su configuración está en `config/packupdater.properties`. La URL configurada apunta al manifiesto público:

`https://raw.githubusercontent.com/nooowilson67-beep/Electric-Modpack/main/pack.toml`

La instalación inicial requiere instalar el perfil y PackUpdater una vez. En los siguientes arranques PackUpdater consulta el manifiesto y sincroniza los archivos antes de entrar al juego.

## Contenido

- `pack.toml` y `index.toml`: manifiesto e índice Packwiz.
- `mods/*.pw.toml`: 168 mods del perfil y PackUpdater, con fuentes, hashes y destino cliente/servidor.
- `config/`: configuración compartida del perfil.
- `resourcepacks/`: paquetes de recursos incluidos en el perfil.
- `licenses/`: licencia MIT del artefacto mcbuild Live.

Los JAR de los mods no se versionan en Git. Packwiz los descarga desde sus proveedores usando los metadatos y hashes. El JAR `mcbuild_live-1.0.0.jar`, que no tiene distribución de Modrinth/CurseForge identificada, está publicado como asset del release [mcbuild-live-v1.0.0](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/mcbuild-live-v1.0.0), con atribución al proyecto fuente MIT.

## Notas importantes

- Dos manifiestos declaran mods solo de servidor: Chunk Claim y Lithostitched. Packwiz no los instalará en el cliente.
- El inventario del servidor contiene otros mods que no forman parte del perfil cliente L9; este repositorio no reemplaza ni actualiza por sí solo la instalación del servidor.
- Los JAR locales de Icy's Better Horses y Lithostitched no coinciden byte a byte con sus versiones oficiales publicadas. Los metadatos apuntan a las versiones oficiales; la primera sincronización reemplazará esos archivos locales modificados cuando corresponda.
- `mcbuild_live` necesita su servicio externo de backend/API configurado para funcionar. Publicar el mod no despliega ese servicio.
- El pack está preparado para sincronización, pero falta validar una instalación limpia y un arranque real en un cliente antes de distribuirlo a jugadores.

## Mantenimiento

Desde esta carpeta:

```powershell
packwiz refresh
git add -A
git commit -m "Update Electric modpack"
git push
```

No cambiar la versión de Minecraft o NeoForge sin probar primero cliente y servidor.
### Electric patched Icy's Better Horses

The profile deliberately pins an unofficial Electric compatibility derivative instead of the upstream Modrinth file. Its binary is delivered from the [Electric Fix release](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-icys-better-horses-fix-v2.1.7), with a fixed SHA-1 in `mods/icys-better-horses.pw.toml`. The build is not official and is not affiliated with Icywhenhot. Original attribution and the Bare Minimum License v1.0 are preserved in `licenses/icy-better-horses-BML.txt`. The derivative changes `VehicleStepMixin.class` and `icys-better-horses.mixins.json` relative to upstream 2.1.7.