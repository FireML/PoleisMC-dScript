CompressedAcaciaLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Acacia Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMmViNjhlYjY4Njg0ZjBjMjdiODk1NmRmMjhiN2UzYTg3MDE1MjRiMjIwZjIzYjk2ZDZiNjlkOGYyMGQ0YmVlNyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Acacia_Log|Acacia_Log|Acacia_Log
            - Acacia_Log|Acacia_Log|Acacia_Log
            - Acacia_Log|Acacia_Log|Acacia_Log

CompressedAcaciaLog_Uncraft:
    type: item
    debug: false
    material: Acacia_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedAcaciaLog_Item
            output_quantity: 9