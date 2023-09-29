EmeraldBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#4aff8f]>Emerald Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzFkODI3YTVkZWNiMGFlNzMwYWJiNjk2MTc3NzZlMTg5NGYyYmRiNDY5Njg1NDA0MzMxMTVkMzY4OGZiYWMzOCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - emerald_block|emerald_block|emerald_block
            - emerald_block|emerald_block|emerald_block
            - emerald_block|emerald_block|emerald_block

EmeraldBlockBundle_Uncraft:
    type: item
    debug: false
    material: emerald_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: EmeraldBlockBundle_Item
            output_quantity: 9
