package com.electric.compat.owl;

import aquariusplayz.animalgarden.owl.setup.ClientInit;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.fml.common.EventBusSubscriber;
import net.neoforged.neoforge.client.event.EntityRenderersEvent;

/**
 * Animal Garden - Owl 1.2.2 subscribes to these MOD-bus events on the GAME
 * bus. Register the same public callbacks on the correct NeoForge MOD bus.
 */
@EventBusSubscriber(
    modid = "electric_owl_compat",
    value = Dist.CLIENT,
    bus = EventBusSubscriber.Bus.MOD
)
public final class OwlClientRegistration {
    private OwlClientRegistration() {
    }

    @SubscribeEvent
    public static void registerLayerDefinitions(EntityRenderersEvent.RegisterLayerDefinitions event) {
        ClientInit.registerLayerDefinitions(event);
    }

    @SubscribeEvent
    public static void registerEntityRenderers(EntityRenderersEvent.RegisterRenderers event) {
        ClientInit.registerEntityRenderer(event);
    }
}