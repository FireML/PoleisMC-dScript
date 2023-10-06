ChorusFlowerBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Chorus Flower Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzE4YjU1ZjI2ZThjYzVjNjlkOTMzNDFlMWMwNTdhYjlhZTcwYTc3NzZhYjBhOWMzNTY2MWZiNjFmODM3Zjk1MyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Chorus_flower|Chorus_flower|Chorus_flower
            - Chorus_flower|Chorus_flower|Chorus_flower
            - Chorus_flower|Chorus_flower|Chorus_flower

ChorusFlowerBundle_Uncraft:
    type: item
    debug: false
    material: Chorus_flower
    no_id: true
    recipes:
        1:
            type: shapeless
            input: script:ChorusFlowerBundle_Item
            output_quantity: 9