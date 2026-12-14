package com.electric.compat.owl;

import aquariusplayz.animalgarden.owl.setup.ClientInit;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.neoforge.client.event.EntityRenderersEvent;

/**
 * Client-only compatibility for Animal Garden - Owl on NeoForge 1.21.1.
 * Register directly on this mod's MOD bus; do not rely on event-subscriber scanning.
 */
@Mod(value = "electric_owl_compat", dist = Dist.CLIENT)
public final class ElectricOwlCompat {
    public ElectricOwlCompat(IEventBus modBus) {
        modBus.addListener((EntityRenderersEvent.RegisterLayerDefinitions event) ->
            ClientInit.registerLayerDefinitions(event)
        );
        modBus.addListener((EntityRenderersEvent.RegisterRenderers event) ->
            ClientInit.registerEntityRenderer(event)
        );
    }
}