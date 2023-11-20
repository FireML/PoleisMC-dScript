CompressedSugar_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Sugar
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2E2YWE0MGRiNzQxYTZjYmVkYjExOWEzZTVjYmE4YTg3ZjdlYzhmNzRkMjY4YWQ4MjgyYTQ2ZTVlMDU0ZmNiOSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Sugar|Sugar|Sugar
            - Sugar|Sugar|Sugar
            - Sugar|Sugar|Sugar

CompressedSugar_Uncraft:
    type: item
    debug: false
    material: Sugar
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedSugar_Item
            output_quantity: 9