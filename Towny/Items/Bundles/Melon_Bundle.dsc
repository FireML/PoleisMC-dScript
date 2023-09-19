MelonBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Melon Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzE2ZTJlN2RjMjU4ZDcxNjMzM2I4ZDI5MGQ2N2I2MDIyMjhlYzBhNmZmMTAzMmQ0NGUyYTNiOGZhYjE4YWI0MSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - melon_slice|melon_slice|melon_slice
            - melon_slice|melon_slice|melon_slice
            - melon_slice|melon_slice|melon_slice

MelonBundle_Uncraft:
    type: item
    debug: false
    material: melon_slice
    no_id: true
    recipes:
        1:
            type: shapeless
            input: MelonBundle_Item
            output_quantity: 9
