CompressedJungleLog_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Jungle Log
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjIzNWU5YjgzMmFlYjE4OGIzNTk1M2ZjMzhjMmM4ZjU1Y2U3YTQ0YTEyZGY4YmM5MzIxNzBmY2Q2NzU3YmYzIn19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Jungle_Log|Jungle_Log|Jungle_Log
            - Jungle_Log|Jungle_Log|Jungle_Log
            - Jungle_Log|Jungle_Log|Jungle_Log

CompressedJungleLog_Uncraft:
    type: item
    debug: false
    material: Jungle_Log
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedJungle_Log_Item
            output_quantity: 9