RefinedCopper_Item:
    type: item
    debug: false
    material: copper_ingot
    display name: <&color[#B87333]>Refined Copper
    lore:
    - <empty>
    - <&color[#B87333]>An improved form of Copper
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:1
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
        unbreakable: true
    recipes:
        1:
           type: smithing
           template: vex_armor_trim_smithing_template
           base: MoltenCopper_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedCopper_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#B87333]>Compact Refined Copper
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODc2NDA2MGI4MThlNGE2NzA2NzEzYzg1MWRmNTJhZmZiNzAwODM3MDE5Y2JkNzcxMjZlYTE1NGU3MGNkNjcxYyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - RefinedCopper_Item|RefinedCopper_Item|RefinedCopper_Item
            - RefinedCopper_Item|RefinedCopper_Item|RefinedCopper_Item
            - RefinedCopper_Item|RefinedCopper_Item|RefinedCopper_Item

Compact_RefinedCopper_Uncraft:
    type: item
    debug: false
    material: RefinedCopper_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedCopper_Item
            output_quantity: 9
