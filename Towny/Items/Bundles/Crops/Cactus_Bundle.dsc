CactusBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Cactus Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzY1NDAwZDNlNjVkMmUwNTI2ZTk2OWVkNWNhZDg5N2FmNjU2ZGM1YzA1M2QyNDFlZTc1Zjg0MmJmZDJmYTY3MSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - cactus|cactus|cactus
            - cactus|cactus|cactus
            - cactus|cactus|cactus

CactusBundle_Uncraft:
    type: item
    debug: false
    material: cactus
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CactusBundle_Item
            output_quantity: 9
