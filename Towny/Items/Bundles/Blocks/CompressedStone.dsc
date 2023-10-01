CompressedStone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Stone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOWFmODMxM2EyODg2ZWQ5OTBhM2QzODE3MTYzNGNjN2JhOTUyOGJiMDBkNGI1M2NiMGQ3MTJiMWNiMjA2YmQ0ZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Stone|Stone|Stone
            - Stone|Stone|Stone
            - Stone|Stone|Stone

CompressedStone_Uncraft:
    type: item
    debug: false
    material: Stone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedStone_Item
            output_quantity: 9
