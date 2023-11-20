CompressedRabbitHide_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Rabbit Hide
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODA3YTI5ZmY0MjE1ZjA4ODJhNDlmZmMyNzk1MDkyMDEyYzM0MDdlMjNlM2NjNTQwMmU4NjZkMzIzN2QwMjg5ZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Rabbit_Hide|Rabbit_Hide|Rabbit_Hide
            - Rabbit_Hide|Rabbit_Hide|Rabbit_Hide
            - Rabbit_Hide|Rabbit_Hide|Rabbit_Hide

CompressedRabbitHide_Uncraft:
    type: item
    debug: false
    material: Rabbit_Hide
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedRabbitHide_Item
            output_quantity: 9