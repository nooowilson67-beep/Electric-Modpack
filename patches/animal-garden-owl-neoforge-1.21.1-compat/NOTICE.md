# Electric Animal Garden Owl Compatibility 1.0.0

Client-only NeoForge compatibility add-on for Animal Garden - Owl 1.2.2 on Minecraft 1.21.1 / NeoForge 21.1.x.

## Problem

Animal Garden - Owl 1.2.2 registers `ClientInit` with `@EventBusSubscriber` using the default GAME bus. Its `registerLayerDefinitions` and `registerEntityRenderer` methods subscribe to `EntityRenderersEvent` events that are posted on the MOD bus. The callbacks are therefore not called. The player-renderer mixin later requests `animalgarden_owl:owl#main`, which was never registered, and the client crashes during renderer reload.

## Fix

This independent add-on declares a client-only `@EventBusSubscriber` on `EventBusSubscriber.Bus.MOD` and forwards both event callbacks to the original mod's public `ClientInit.registerLayerDefinitions` and `ClientInit.registerEntityRenderer` methods. It does not copy or modify any Animal Garden code or binary. It leaves the original mod and the Owl mob itself intact.

The add-on is installed on clients only. It requires Animal Garden - Owl 1.2.1+ and NeoForge 21.1.x. It does not need to be installed on the dedicated server.

Source: `src/com/electric/compat/owl/`. Build helper: `../../build-animal-garden-owl-compat.ps1`.

The original Animal Garden - Owl mod remains the property of its author and is distributed separately from its official provider.