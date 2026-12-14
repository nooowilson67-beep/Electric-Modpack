# Electric patch: Platform NeoForge 1.4.2

This is an LGPL-3.0-compatible modification of the Platform NeoForge 1.4.2 library by ItsBlackGear.

## Problem addressed

On Minecraft 1.21.1 / NeoForge 21.1.x, a client tick can reach `DynamicBlockRenderingHandler` before a `ModConfigSpec.ConfigValue` is readable. Platform's NeoForge adapter originally called `ModConfigSpec.ConfigValue.get()` directly, allowing NeoForge's `IllegalStateException` to escape and crash the client.

## Change

Only `ForgeConfigValue.get()` is changed. It now tries the normal configured value first, and returns `ModConfigSpec.ConfigValue.getDefault()` only when NeoForge throws `IllegalStateException` while the config is not ready. Once the config is loaded, normal user-configured values are returned. No config file is overwritten.

The upstream VanillaBackport 1.2.2 JAR is not modified. The change is in Platform's config adapter.

## Build target

- Minecraft 1.21.1
- NeoForge 21.1.264
- Platform 1.4.2
- Java 21

## Corresponding source

`src/com/blackgear/platform/core/util/config/neoforge/ForgeConfigValue.java` is the source used to compile the replacement class contained in the patched JAR. The replacement class is compiled against the original Platform 1.4.2 JAR and NeoForge 21.1.264 universal JAR. The only changed entry in the Platform archive is `com/blackgear/platform/core/util/config/neoforge/ForgeConfigValue.class`.

Upstream project: https://github.com/ItsBlackGear/Platform
License: LGPL-3.0; full text at `../../licenses/Platform-LGPL-3.0.txt`.

This is an unofficial compatibility build maintained for the Electric modpack and is not endorsed by ItsBlackGear.