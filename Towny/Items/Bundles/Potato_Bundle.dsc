PotatoBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Potato Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmNhZTVkMDM3OWZlNzNiOTQwNDIxNzhkODdkOTgyOThkM2NkZTdkYTEyNmIxOGRjY2U0YTNhNmM2NjNmYWZiNyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - potato|potato|potato
            - potato|potato|potato
            - potato|potato|potato

PotatoBundle_Uncraft:
    type: item
    debug: false
    material: potato
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PotatoBundle_Item
            output_quantity: 9
