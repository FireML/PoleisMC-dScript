RefinedLapis_Item:
    type: item
    debug: false
    material: lapis_lazuli
    display name: <&9>Refined Lapis
    lore:
    - <empty>
    - <&9>An improved form of Lapis
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 101
    recipes:
        1:
           type: smithing
           template: eye_armor_trim_smithing_template
           base: MoltenLapis_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedLapis_Item:
    type: item
    debug: false
    material: player_head
    display name: <&9>Compact Refined Lapis
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzM5OGE1OTQ2MjkxODNlYjFlOTkzNTE1NGYzNjI0MDMzOTY4ZjAzNDI1NGE1OTRjODgzY2ZiNTk2MzVjNjAifX19
    recipes:
        1:
            type: shaped
            input:
            - RefinedLapis_Item|RefinedLapis_Item|RefinedLapis_Item
            - RefinedLapis_Item|RefinedLapis_Item|RefinedLapis_Item
            - RefinedLapis_Item|RefinedLapis_Item|RefinedLapis_Item

Compact_RefinedLapis_Uncraft:
    type: item
    debug: false
    material: RefinedLapis_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedLapis_Item
            output_quantity: 9
