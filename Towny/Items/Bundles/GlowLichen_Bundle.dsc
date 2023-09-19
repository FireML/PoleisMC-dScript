GlowLichenBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Glow Lichen Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: xxx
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
