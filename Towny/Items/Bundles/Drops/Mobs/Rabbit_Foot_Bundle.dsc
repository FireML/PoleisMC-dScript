CompressedRabbitFoot_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Rabbit Foot
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjNlMDZlZDg4MDkyNDNlMzE3MzkzZjYxNjI2NzliMmMxZmU2OTExZWRhMmQzMGNiOTljZmM4MmQzNDdjYiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Rabbit_Foot|Rabbit_Foot|Rabbit_Foot
            - Rabbit_Foot|Rabbit_Foot|Rabbit_Foot
            - Rabbit_Foot|Rabbit_Foot|Rabbit_Foot

CompressedRabbitFoot_Uncraft:
    type: item
    debug: false
    material: Rabbit_Foot
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedRabbitFoot_Item
            output_quantity: 9