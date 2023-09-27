KelpBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Kelp Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzNhZmIwMTBkZjdiYTdlMGFkYjY3M2JkNzczNTIxY2Y3NjFiNGIyMDRjNjNlYjYzNWNjNWYzNWIxZjYwNWI3ZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Kelp|Kelp|Kelp
            - Kelp|Kelp|Kelp
            - Kelp|Kelp|Kelp

KelpBundle_Uncraft:
    type: item
    debug: false
    material: Kelp
    no_id: true
    recipes:
        1:
            type: shapeless
            input: KelpBundle_Item
            output_quantity: 9
