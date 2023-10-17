CompressedHayBale_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Hay Block
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjdjMzNjZDBjMTRiYTgzMGRhMTQ5OTA3ZjdhNmFhZTgzNWI2YTM1YWVhMDFlMGNlMDczZmIzYzU5Y2M0NjMyNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Hay_Block|Hay_Block|Hay_Block
            - Hay_Block|Hay_Block|Hay_Block
            - Hay_Block|Hay_Block|Hay_Block

CompressedHayBale_Uncraft:
    type: item
    debug: false
    material: Hay_Block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedHayBale_Item
            output_quantity: 9