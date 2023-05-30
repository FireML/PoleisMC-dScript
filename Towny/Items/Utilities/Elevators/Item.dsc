Elevator_Block:
    type: item
    debug: false
    material: bone_block
    display name: <&b>Elevator Block
    enchantments:
    - unbreaking:10
    recipes:
        1:
            type: shaped
            output_quantity: 1
            input:
            - air|bone_block|air
            - bone_block|ender_pearl|bone_block
            - air|bone_block|air
    mechanisms:
      custom_model_data: 1
      hides: enchants