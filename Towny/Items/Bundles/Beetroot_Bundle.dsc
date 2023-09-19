BeetrootBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Beetroot Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWFmMGVhMGQ5MzgwNzU1ZmNlOWMxOWJlMTljY2Y4ZWFmNDQzMDU5N2FjOTQ5ODZhYmM2MDcxZGI0M2I3YmM3ZSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - beetroot|beetroot|beetroot
            - beetroot|beetroot|beetroot
            - beetroot|beetroot|beetroot

BeetrootBundle_Uncraft:
    type: item
    debug: false
    material: beetroot
    no_id: true
    recipes:
        1:
            type: shapeless
            input: BeetrootBundle_Item
            output_quantity: 9