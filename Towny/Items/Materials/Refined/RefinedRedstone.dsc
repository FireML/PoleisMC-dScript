RefinedRedstone_Item:
    type: item
    debug: false
    material: redstone
    display name: <&c>Refined Redstone
    lore:
    - <empty>
    - <&c>An improved form of Redstone
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 101
    recipes:
        1:
           type: smithing
           template: RedstoneBlockBundle_Item
           base: MoltenRedstone_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedRedstone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&c>Compact Refined Redstone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYWVkYzUwZmYzNTExNTFiZjU0ZDFlYjIxMDVmZjQxNTg3YjA4YWM3MWNjOGIwZDUzMDk4ZTBkNTMxOWRlMDkyYyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - RefinedRedstone_Item|RefinedRedstone_Item|RefinedRedstone_Item
            - RefinedRedstone_Item|RefinedRedstone_Item|RefinedRedstone_Item
            - RefinedRedstone_Item|RefinedRedstone_Item|RefinedRedstone_Item

Compact_RefinedRedstone_Uncraft:
    type: item
    debug: false
    material: RefinedRedstone_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedRedstone_Item
            output_quantity: 9
