GlowBerryBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Glow Berry Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzgyZjc0YTUyYjVlZjdiMTNjMTg1ZmRkNjgwMmZiYmVkZGFmZGY5ZTdhNmEzNGE4Mjg4NGRjODc2NjlkMWMyMiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - glow_berries|glow_berries|glow_berries
            - glow_berries|glow_berries|glow_berries
            - glow_berries|glow_berries|glow_berries

GlowBerryBundle_Uncraft:
    type: item
    debug: false
    material: glow_berries
    no_id: true
    recipes:
        1:
            type: shapeless
            input: GlowBerryBundle_Item
            output_quantity: 9
