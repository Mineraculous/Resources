# Mineraculous Resources

Public resource and data reference repository containing the official assets, data-driven definitions, generated outputs, and built-in packs synced from **Mineraculous** and **Mineraculous Expansion: Kamikotizations**.

[![Available on GitHub](https://rawcdn.githack.com/intergrav/devins-badges/1aec26abb75544baec37249f42008b2fcc0e731f/assets/cozy/available/github_vector.svg)](https://github.com/Mineraculous/Resources)
[![Read the Documentation](https://rawcdn.githack.com/intergrav/devins-badges/1aec26abb75544baec37249f42008b2fcc0e731f/assets/cozy/documentation/ghpages_vector.svg)](https://mineraculous.wiki.thomasglasser.dev/)
[![Discord](https://rawcdn.githack.com/intergrav/devins-badges/1aec26abb75544baec37249f42008b2fcc0e731f/assets/cozy/social/discord-singular_vector.svg)](https://discord.gg/Vd6yX2ngWX)

---

## 📁 Repository Overview

```
Resources/
├── mineraculous/                   # Synced resources & generated data for Mineraculous
│   ├── META-INF/                   # Access transformers, enum extensions, & interface injections
│   ├── assets/mineraculous/        # Textures, GeckoLib models, animations, shaders, sounds, lang, & looks
│   ├── data/                       # Abilities, Miraculouses, Kamikotizations, data maps, loot tables, tags, & wiki
│   ├── packs/mineraculous/         # Built-in optional packs (e.g., akumatization)
│   ├── reports/                    # Generated registry, tag, advancement, & look reports
│   ├── icon.png
│   └── mineraculous.mixins.json
└── mineraculouskamikotizations/    # Synced resources & generated data for Mineraculous Expansion: Kamikotizations
    ├── META-INF/                   # Access transformer configuration
    ├── assets/mineraculouskamikotizations/ # Expansion textures, models, lang, & looks
    ├── data/                       # Expansion Kamikotizations, data maps, loot tables, tags, & wiki entries
    ├── reports/                    # Generated tag reports
    ├── icon.png
    └── mineraculouskamikotizations.mixins.json
```

---

## 🛠 What's Included

This repository is automatically synchronized from the source repositories so creators can inspect official files without extracting mod JARs:

* **Assets (`assets/`)**: Textures (item sprites, entity/armor textures, glowmasks, GUI sprites), GeckoLib `.geo.json` models, `.animation.json` files, custom shaders, sound events, `en_us` / localized language files, and built-in **Look** definitions (`mineraculous/looks/`).
* **Data (`data/`)**: Data-driven JSON definitions for Abilities, Miraculouses, Kamikotizations, Butterfly Variants, Data Maps (Lucky Charms, Effects, Attribute Modifiers, Ageables, Projectile Damage Types), Loot Tables, Recipes, Advancements, Tags, and Modonomicon wiki books.
* **Built-In Packs (`packs/`)**: Optional bundled resource/data packs shipped with Mineraculous (such as `akumatization`).
* **Reports (`reports/`)**: Datagen reference dumps for registries, tags, advancements, and looks.

---

## 🚀 Common Uses

* **Resource Packs & Custom Looks**: Inspect official Look JSONs, texture paths, and UV layouts to build compatible resource packs or standalone Look Packs.
* **Data Packs**: Reference existing Abilities, Miraculouses, Kamikotizations, Data Maps, and Tags alongside [Tommy's JSON Generator](https://jsons.thomasglasser.dev/).
* **Translations**: Use `assets/<namespace>/lang/` as the source reference when contributing or creating localizations.
* **Addon Development**: Cross-check built-in registry keys, tags, and asset structures when developing Java addons with [Addon-MDK](https://github.com/Mineraculous/Addon-MDK).

---

## 🔗 Links

* 🌐 [Official Wiki](https://mineraculous.wiki.thomasglasser.dev/)
* 🛠️ [Tommy's JSON Generator & Guides](https://jsons.thomasglasser.dev/)
* 🎨 [Templates (Blockbench Models)](https://github.com/Mineraculous/Templates)
* 🧩 [Addon-MDK](https://github.com/Mineraculous/Addon-MDK)
* 🦋 [Mineraculous Expansion: Kamikotizations](https://github.com/Mineraculous/Mineraculous-Expansion-Kamikotizations)
* 💬 [Discord Community](https://discord.gg/Vd6yX2ngWX)
