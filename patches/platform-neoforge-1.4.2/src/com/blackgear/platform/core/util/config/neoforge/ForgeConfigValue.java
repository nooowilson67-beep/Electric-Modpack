package com.blackgear.platform.core.util.config.neoforge;

import com.blackgear.platform.core.util.config.ConfigBuilder;
import net.neoforged.neoforge.common.ModConfigSpec;
import java.util.List;

/**
 * Electric compatibility patch for Platform 1.4.2.
 * During early client ticks, NeoForge can throw while the config is still
 * loading. Until it is ready, return the value's declared default.
 */
public class ForgeConfigValue<T> implements ConfigBuilder.ConfigValue<T> {
    private final ModConfigSpec.ConfigValue<T> value;

    public ForgeConfigValue(ModConfigSpec.ConfigValue<T> value) {
        this.value = value;
    }

    @Override
    public List<String> getPath() {
        return this.value.getPath();
    }

    @Override
    public T get() {
        try {
            return this.value.get();
        } catch (IllegalStateException configNotLoaded) {
            return this.value.getDefault();
        }
    }

    @Override
    public ConfigBuilder next() {
        return new ForgeConfigBuilder(this.value.next());
    }

    @Override
    public void save() {
        this.value.save();
    }

    @Override
    public void set(T value) {
        this.value.set(value);
    }

    @Override
    public void clearCache() {
        this.value.clearCache();
    }
}