CompressedPrismarineCrystals_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Prismarine Crystals
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2E1YTA3MTVjNjIxMjJkZWQ2NWFmNGVhZTA5NjlmMjNmNTcxYjBhZmE1MGNmOTNmYzllZTJhZjRjN2IzNGUxMiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Prismarine_Crystals|Prismarine_Crystals|Prismarine_Crystals
            - Prismarine_Crystals|Prismarine_Crystals|Prismarine_Crystals
            - Prismarine_Crystals|Prismarine_Crystals|Prismarine_Crystals

CompressedPrismarineCrystals_Uncraft:
    type: item
    debug: false
    material: Prismarine_Crystals
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedPrismarineCrystals_Item
            output_quantity: 9