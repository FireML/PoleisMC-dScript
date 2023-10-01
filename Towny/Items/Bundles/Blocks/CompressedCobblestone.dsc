CompressedCobblestone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cobblestone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGMxNzU0ODUxZTM2N2U4YmViYTJhNmQ4ZjdjMmZlZGU4N2FlNzkzYWM1NDZiMGYyOTlkNjczMjE1YjI5MyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cobblestone|Cobblestone|Cobblestone
            - Cobblestone|Cobblestone|Cobblestone
            - Cobblestone|Cobblestone|Cobblestone

CompressedCobblestone_Uncraft:
    type: item
    debug: false
    material: Cobblestone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCobblestone_Item
            output_quantity: 9
