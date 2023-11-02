RefinedIron_Item:
    type: item
    debug: false
    material: iron_ingot
    display name: <&color[#A19D94]>Refined Iron
    lore:
    - <empty>
    - <&color[#A19D94]>An improved form of Iron
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 101
    recipes:
        1:
           type: smithing
           template: shaper_armor_trim_smithing_template
           base: MoltenIron_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedIron_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#A19D94]>Compact Refined Iron
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDBmOGRmYTVlZmM3NTYzMGNlMGRmNDBhNDliOGY1OWJjMjIyMTRkZTk3ZTNmYjQ0YjNjNTZlOGE5YzhhNTZiNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - RefinedIron_Item|RefinedIron_Item|RefinedIron_Item
            - RefinedIron_Item|RefinedIron_Item|RefinedIron_Item
            - RefinedIron_Item|RefinedIron_Item|RefinedIron_Item

Compact_RefinedIron_Uncraft:
    type: item
    debug: false
    material: RefinedIron_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedIron_Item
            output_quantity: 9
