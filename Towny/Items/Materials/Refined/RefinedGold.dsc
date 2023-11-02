RefinedGold_Item:
    type: item
    debug: false
    material: gold_ingot
    display name: <&color[#FFD700]>Refined Gold
    lore:
    - <empty>
    - <&color[#FFD700]>An improved form of Gold
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 101
    recipes:
        1:
           type: smithing
           template: sentry_armor_trim_smithing_template
           base: MoltenGold_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedGold_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#FFD700]>Compact Refined Gold
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmNhYWNlMGJiMDIzYmZmYmM4M2FmZWI0NjEzNTQzOWEyNjE2YzIyMWIyYTc1MDNlZTg1NWU5MzVjMzRiZmY3MSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - RefinedGold_Item|RefinedGold_Item|RefinedGold_Item
            - RefinedGold_Item|RefinedGold_Item|RefinedGold_Item
            - RefinedGold_Item|RefinedGold_Item|RefinedGold_Item

Compact_RefinedGold_Uncraft:
    type: item
    debug: false
    material: RefinedGold_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedGold_Item
            output_quantity: 9
