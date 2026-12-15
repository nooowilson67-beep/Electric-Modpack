# Electric ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Â cliente Minecraft 1.21.1 NeoForge

Repositorio Packwiz para distribuir el perfil cliente de **Electric** y sincronizar sus cambios mediante **PackUpdater 1.7.0**.

## Compatibilidad

- Minecraft 1.21.1
- NeoForge 21.1.264
- Packwiz format 1.1.0
- PackUpdater 1.7.0

## Actualizaciones

PackUpdater estÃƒÆ’Ã‚Â¡ declarado en `mods/packupdater.pw.toml` y su configuraciÃƒÆ’Ã‚Â³n estÃƒÆ’Ã‚Â¡ en `config/packupdater.properties`. La URL configurada apunta al manifiesto pÃƒÆ’Ã‚Âºblico:

`https://raw.githubusercontent.com/nooowilson67-beep/Electric-Modpack/main/pack.toml`

La instalaciÃƒÆ’Ã‚Â³n inicial requiere instalar el perfil y PackUpdater una vez. En los siguientes arranques PackUpdater consulta el manifiesto y sincroniza los archivos antes de entrar al juego.

## Contenido

- `pack.toml` y `index.toml`: manifiesto e ÃƒÆ’Ã‚Â­ndice Packwiz.
- `mods/*.pw.toml`: 168 mods del perfil y PackUpdater, con fuentes, hashes y destino cliente/servidor.
- `config/`: configuraciÃƒÆ’Ã‚Â³n compartida del perfil.
- `resourcepacks/`: paquetes de recursos incluidos en el perfil.
- `licenses/`: licencias de mcbuild Live y los parches de compatibilidad de Icy Better Horses y Wakes.

Los JAR de los mods no se versionan en Git. Packwiz los descarga desde sus proveedores usando los metadatos y hashes. El JAR `mcbuild_live-1.0.0.jar`, que no tiene distribuciÃƒÆ’Ã‚Â³n de Modrinth/CurseForge identificada, estÃƒÆ’Ã‚Â¡ publicado como asset del release [mcbuild-live-v1.0.0](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/mcbuild-live-v1.0.0), con atribuciÃƒÆ’Ã‚Â³n al proyecto fuente MIT.

## Notas importantes

- Dos manifiestos declaran mods solo de servidor: Chunk Claim y Lithostitched. Packwiz no los instalarÃƒÆ’Ã‚Â¡ en el cliente.
- El inventario del servidor contiene otros mods que no forman parte del perfil cliente L9; este repositorio no reemplaza ni actualiza por sÃƒÆ’Ã‚Â­ solo la instalaciÃƒÆ’Ã‚Â³n del servidor.
- Icy's Better Horses estÃƒÆ’Ã‚Â¡ fijado a la versiÃƒÆ’Ã‚Â³n parcheada de Electric. Lithostitched es exclusivamente de servidor y no se instala en el perfil cliente.
- `mcbuild_live` necesita su servicio externo de backend/API configurado para funcionar. Publicar el mod no despliega ese servicio.
- El pack estÃƒÆ’Ã‚Â¡ preparado para sincronizaciÃƒÆ’Ã‚Â³n, pero falta validar una instalaciÃƒÆ’Ã‚Â³n limpia y un arranque real en un cliente antes de distribuirlo a jugadores.

## Mantenimiento

Desde esta carpeta:

```powershell
packwiz refresh
git add -A
git commit -m "Update Electric modpack"
git push
```

No cambiar la versiÃƒÆ’Ã‚Â³n de Minecraft o NeoForge sin probar primero cliente y servidor.
### Electric patched Icy's Better Horses

The profile deliberately pins an unofficial Electric compatibility derivative instead of the upstream Modrinth file. Its binary is delivered from the [Electric Fix release](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-icys-better-horses-fix-v2.1.7), with a fixed SHA-1 in `mods/icys-better-horses.pw.toml`. The build is not official and is not affiliated with Icywhenhot. Original attribution and the Bare Minimum License v1.0 are preserved in `licenses/icy-better-horses-BML.txt`. The derivative changes `VehicleStepMixin.class` and `icys-better-horses.mixins.json` relative to upstream 2.1.7.

### Wakes Reforged ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Â early-config fix

The profile replaces upstream Wakes Reforged 1.4.1 with an unofficial community patch by florianfinn. It fixes the early WakeHandler config read that crashes when NeoForge has not loaded the client config yet. The patch changes only WakeHandler.class in executable code and keeps the managed filename so Packwiz replaces, rather than duplicates, the original JAR. The patched binary and notice are published in the [Electric Wakes fix release](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-wakes-early-config-fix-v1.4.1). Source and patcher: https://github.com/florianfinn/Wakes/tree/fix/1.21.1-early-config. License: GPL-3.0, copied to licenses/wakes-reforged-early-config-fix-GPL-3.0.txt. Original work: Project8gbDeRam, Goby56 and contributors.


### Platform 1.4.2 ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Â config timing fix

Electric pins an unofficial LGPL-3.0-compatible Platform 1.4.2 NeoForge build. It makes the NeoForge config adapter return the declared default only if a config value is accessed before NeoForge has loaded it; configured values are used normally afterward. VanillaBackport 1.2.2 itself remains the unmodified official JAR. The replacement class source, notice and license are in patches/platform-neoforge-1.4.2/ and licenses/Platform-LGPL-3.0.txt. The patched binary is in the [Electric Platform config-safe release](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-platform-config-safe-1.4.2). Upstream project: https://github.com/ItsBlackGear/Platform. This unofficial build is not endorsed by ItsBlackGear.

### Animal Garden - Owl ÃƒÂ¢Ã¢â€šÂ¬Ã¢â‚¬Â NeoForge 1.21.1 compatibility

The official Animal Garden - Owl 1.2.2 NeoForge build subscribes its client renderer callbacks to the wrong event bus. This leaves `animalgarden_owl:owl#main` unregistered, and the player renderer then crashes while creating the shoulder layer. Electric includes a small client-only compatibility add-on that forwards the original mod's public `ClientInit` layer and renderer registration callbacks on the NeoForge MOD bus. The original Owl JAR remains unmodified and continues to be obtained from its official CurseForge source. The compatibility add-on is declared as `side = "client"`, so servers do not need it. Its source, MIT license and build helper are in `patches/animal-garden-owl-neoforge-1.21.1-compat/` and `licenses/electric-owl-compat-MIT.txt`. Release: https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-animal-garden-owl-compat-1.0.0.
### GitHub-hosted mod downloads

The PackUpdater manifest and all mod metadata remain hosted in this repository. In addition, 32 unmodified JARs whose embedded metadata declares MIT, BSD-3-Clause, CC0-1.0, or Academic Free License 3.0 are delivered from the [Electric Modpack GitHub mod mirror](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-mods-github-mirror-1.21.1-2026-12-14). Their Packwiz download URLs are pinned to that release and their notice/license texts are delivered to config/ELECTRIC-THIRD-PARTY-NOTICES.txt.

Mods whose metadata declares All Rights Reserved, a restrictive/protective license, non-commercial terms, or an unclear license are not copied into this mirror. Their Packwiz entries continue to use the publisher-approved Modrinth/CurseForge source unless explicit permission is obtained. Therefore not every third-party JAR can legally be delivered from this repository's GitHub Releases.
### Tectonic 3.0.22 — NeoForge 1.21.1 dependency correction

The former Tectonic 3.0.28 NeoForge JAR bundled Apollib 1.1.6 but referenced the Lithostitched 1.8.1 API without declaring Lithostitched as a NeoForge dependency. That caused a client mod-construction failure before renderer registration. Electric now pins Tectonic 3.0.22 for NeoForge 1.21.1, whose metadata explicitly requires Lithostitched 1.6.0+ on both sides. Lithostitched 1.8.1 is installed on both client and server sides and bundles the required Apollib 1.2.0. Both unchanged upstream JARs are hosted in the [Electric worldgen dependency release](https://github.com/nooowilson67-beep/Electric-Modpack/releases/tag/electric-worldgen-dependency-fix-mc1.21.1-2026-12-15). The complete MIT attribution and license text, including the embedded Apollib notice, is in the versioned third-party notice file.
