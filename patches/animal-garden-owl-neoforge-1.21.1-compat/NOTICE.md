# Electric Animal Garden Owl Compatibility 1.0.1

Client-only NeoForge compatibility add-on for Animal Garden - Owl 1.2.2 on Minecraft 1.21.1 / NeoForge 21.1.x.

## Problem

Animal Garden - Owl 1.2.2 registers ClientInit with EventBusSubscriber using the default GAME bus. Its registerLayerDefinitions and registerEntityRenderer methods subscribe to EntityRenderersEvent events that are posted on the MOD bus. The callbacks are therefore not called. The player-renderer mixin later requests animalgarden_owl:owl#main, which was never registered, and the client crashes during renderer reload.

## Fix

Version 1.0.0 used a separate EventBusSubscriber class, but the client's runtime log confirmed that the forwarding callbacks were not activated. Version 1.0.1 removes that scanner-dependent path. The Mod entrypoint receives NeoForge's mod-specific IEventBus in its constructor and registers both typed listeners directly with addListener. Each listener forwards to the original mod's public ClientInit.registerLayerDefinitions and ClientInit.registerEntityRenderer methods.

This independent add-on does not copy or modify any Animal Garden code or binary. It leaves the original mod and the Owl mob itself intact.

The add-on is installed on clients only. It requires Animal Garden - Owl 1.2.1+ and NeoForge 21.1.x. It does not need to be installed on the dedicated server.

Source: src/com/electric/compat/owl/. Build helper: build.ps1.

The original Animal Garden - Owl mod remains the property of its author and is distributed separately from its official provider.
