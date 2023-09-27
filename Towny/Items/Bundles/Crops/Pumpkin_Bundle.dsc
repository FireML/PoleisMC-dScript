PumpkinBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Pumpkin Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWM4ZTE1ZGFhMWEyZmY3YTk3MmZhYTNkN2MxYjAxN2FmZWUxYzdkMDBjZWUwNzZhMGI4MzBjNjdjOGExOTI0OSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - pumpkin|pumpkin|pumpkin
            - pumpkin|pumpkin|pumpkin
            - pumpkin|pumpkin|pumpkin

PumpkinBundle_Uncraft:
    type: item
    debug: false
    material: pumpkin
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PumpkinBundle_Item
            output_quantity: 9
