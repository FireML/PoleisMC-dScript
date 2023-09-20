GlowLichenBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Glow Lichen Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDBlNjhlYWVkYTc4NDhjMjQxYzg4NTU3NTdlMTc2Y2U1NTVmMDIwMGYyZTljNTg0MzYwOGI3NDBkZWRmZWRkMyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - glow_lichen|glow_lichen|glow_lichen
            - glow_lichen|glow_lichen|glow_lichen
            - glow_lichen|glow_lichen|glow_lichen

GlowLichenBundle_Uncraft:
    type: item
    debug: false
    material: glow_lichen
    no_id: true
    recipes:
        1:
            type: shapeless
            input: GlowLichenBundle_Item
            output_quantity: 9
