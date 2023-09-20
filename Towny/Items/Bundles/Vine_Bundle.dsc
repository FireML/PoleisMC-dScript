VineBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Vine Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNGJhNTc3ZmZiOWJlYzkwY2YwMDcxZDMzNjllYjU2ODA3MTIzMjI2Y2JiZDNkYWM1YjQ1NjNjOWVkMzI5M2UzNCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Vine|Vine|Vine
            - Vine|Vine|Vine
            - Vine|Vine|Vine

VineBundle_Uncraft:
    type: item
    debug: false
    material: Vine
    no_id: true
    recipes:
        1:
            type: shapeless
            input: VineBundle_Item
            output_quantity: 9
