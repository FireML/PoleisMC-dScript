CompressedNetherrack_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Netherrack
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTliOTRlNWFkOTNkYzdhZGY1OTAwNTZkNGExZTAzNDA5MjUzZGZlY2ZjODhlODMxNTQxYzhkZjU0ZmYwNWNhNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Netherrack|Netherrack|Netherrack
            - Netherrack|Netherrack|Netherrack
            - Netherrack|Netherrack|Netherrack

CompressedNetherrack_Uncraft:
    type: item
    debug: false
    material: Netherrack
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedNetherrack_Item
            output_quantity: 9