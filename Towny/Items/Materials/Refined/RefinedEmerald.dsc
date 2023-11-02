RefinedEmerald_Item:
    type: item
    debug: false
    material: Emerald
    display name: <&color[#50C878]>Refined Emerald
    lore:
    - <empty>
    - <&color[#50C878]>An improved form of Emerald
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 101
    recipes:
        1:
           type: smithing
           template: ward_armor_trim_smithing_template
           base: MoltenEmerald_Item
           upgrade: potion[potion_effects=[type=water]]

Compact_RefinedEmerald_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#50C878]>Compact Refined Emerald
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTcxZDhhM2I4Njg1Y2EzNzQ1YjkxYmZlODhmZTQxNTU4OTU0NDFmYmMyOGEzOTE0NjljMjc2N2EwNGM5YiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - RefinedEmerald_Item|RefinedEmerald_Item|RefinedEmerald_Item
            - RefinedEmerald_Item|RefinedEmerald_Item|RefinedEmerald_Item
            - RefinedEmerald_Item|RefinedEmerald_Item|RefinedEmerald_Item

Compact_RefinedEmerald_Uncraft:
    type: item
    debug: false
    material: RefinedEmerald_Item
    no_id: true
    recipes:
        1:
            type: shapeless
            input: Compact_RefinedEmerald_Item
            output_quantity: 9