RefinedIron_Item:
    type: item
    debug: false
    material: iron_ingot
    display name: <&color[#A19D94]>Refined Iron
    lore:
    - <empty>
    - <&color[#A19D94]>An improved form of Iron
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
    recipes:
        1:
           type: smithing
           base: MoltenIron_Item
           upgrade: potion[potion_effects=[type=water]]