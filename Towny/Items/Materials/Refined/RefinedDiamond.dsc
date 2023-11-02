RefinedDiamond_Item:
    type: item
    debug: false
    material: Diamond
    display name: <&color[#b9f2ff]>Refined Diamond
    lore:
    - <empty>
    - <&color[#b9f2ff]>An improved form of Diamond
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 101
    recipes:
        1:
           type: smithing
           template: spire_armor_trim_smithing_template
           base: MoltenDiamond_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedDiamond_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#b9f2ff]>Compact Refined Diamond
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTcxZDhhM2I4Njg1Y2EzNzQ1YjkxYmZlODhmZTQxNTU4OTU0NDFmYmMyOGEzOTE0NjljMjc2N2EwNGM5YiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - RefinedDiamond_Item|RefinedDiamond_Item|RefinedDiamond_Item
            - RefinedDiamond_Item|RefinedDiamond_Item|RefinedDiamond_Item
            - RefinedDiamond_Item|RefinedDiamond_Item|RefinedDiamond_Item

Compact_RefinedDiamond_Uncraft:
    type: item
    debug: false
    material: RefinedDiamond_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedDiamond_Item
            output_quantity: 9