ChorusFruit_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Chorus Fruit Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2NhMmZmMTRjMzYxZWFjNDg5YTM2ZGQxODEyNTdjYWM0ODg0YWI5ZDdiMmZkYTc3N2Q4MGVjODUxZjkyZGI5YSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Chorus Fruit|Chorus Fruit|Chorus Fruit
            - Chorus Fruit|Chorus Fruit|Chorus Fruit
            - Chorus Fruit|Chorus Fruit|Chorus Fruit

ChorusFruit_Uncraft:
    type: item
    debug: false
    material: Chorus Fruit
    no_id: true
    recipes:
        1:
            type: shapeless
            input: ChorusFruit_Item
            output_quantity: 9
