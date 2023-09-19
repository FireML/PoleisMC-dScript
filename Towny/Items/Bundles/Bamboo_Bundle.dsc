BambooBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Bamboo Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzJkMDNjODc2YjllYTIwY2ExZWIzMGVhNjMxZDkwMTNiNWMzNDdkNDRlNjZjZTc3YmQ2OTUyNTkyMzVlMTg4YSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - bamboo|bamboo|bamboo
            - bamboo|bamboo|bamboo
            - bamboo|bamboo|bamboo

BambooBundle_Uncraft:
    type: item
    debug: false
    material: bamboo
    no_id: true
    recipes:
        1:
            type: shapeless
            input: BambooBundle_Item
            output_quantity: 9
