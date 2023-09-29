LapisBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#1855bd]>Lapis Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDg2MGJjOWE1NTQ2ZGQxMDliODYwZDc1NWNmYjNjYWNiYWQ4Y2FjZTcxMGYzZDIwNjE0ZDI2MDRlYmVlNmU2MyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - lapis_block|lapis_block|lapis_block
            - lapis_block|lapis_block|lapis_block
            - lapis_block|lapis_block|lapis_block

LapisBlockBundle_Uncraft:
    type: item
    debug: false
    material: lapis_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LapisBlockBundle_Item
            output_quantity: 9
