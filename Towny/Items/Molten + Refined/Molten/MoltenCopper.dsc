MoltenCopper_Item:
    type: item
    debug: false
    material: lava_bucket
    display name: <&color[#B87333]>Molten Copper
    lore:
    - <empty>
    - <&7><&o>It's hot!
    - <&7><&o>Maybe there's a way to cool it down...
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
    flags:
      PreventUse: true
      PreventFuel: true