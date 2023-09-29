IronBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#e2c0aa]>Iron Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDk4MGQxNmVkMmYxZGJmOWExZDU0ZmFiZGU5MTY2MWU0NjJmOGU5ZmFjZWI2OWE3NTgxM2ZhYjg3Y2VkZmNmZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - iron_block|iron_block|iron_block
            - iron_block|iron_block|iron_block
            - iron_block|iron_block|iron_block

IronBlockBundle_Uncraft:
    type: item
    debug: false
    material: iron_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: IronBlockBundle_Item
            output_quantity: 9
