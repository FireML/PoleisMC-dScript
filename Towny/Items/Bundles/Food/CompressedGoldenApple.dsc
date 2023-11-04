CompressedGoldenApple_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Golden Apple
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDIxY2FiNDA5NWU3MWJkOTI1Y2Y0NjQ5OTBlMThlNDNhZGI3MjVkYjdjYzE3NWZkOWQxZGVjODIwOTE0YjNkZSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Golden_Apple|Golden_Apple|Golden_Apple
            - Golden_Apple|Golden_Apple|Golden_Apple
            - Golden_Apple|Golden_Apple|Golden_Apple

CompressedGoldenApple_Uncraft:
    type: item
    debug: false
    material: Golden_Apple
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGoldenApple_Item
            output_quantity: 9
