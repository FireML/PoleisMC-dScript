RefinedCopper_Item:
    type: item
    debug: false
    material: copper_ingot
    display name: <&color[#B87333]>Refined Copper
    lore:
    - <empty>
    - <&color[#B87333]>An improved form of Copper
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
    recipes:
        1:
           type: smithing
           base: MoltenCopper_Item
           upgrade: potion[potion_effects=[type=water]]