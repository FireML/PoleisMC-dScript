RefinedGold_Item:
    type: item
    debug: false
    material: gold_ingot
    display name: <&color[#FFD700]>Refined Gold
    lore:
    - <empty>
    - <&color[#FFD700]>An improved form of Gold
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
    recipes:
        1:
           type: smithing
           base: MoltenGold_Item
           upgrade: potion[potion_effects=[type=water]]