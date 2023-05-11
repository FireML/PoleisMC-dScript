RefinedRedstone_Item:
    type: item
    debug: false
    material: redstone
    display name: <&c>Refined Redstone
    lore:
    - <empty>
    - <&c>An improved form of Redstone
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
    recipes:
        1:
           type: smithing
           base: MoltenRedstone_Item
           upgrade: potion[potion_effects=[type=water]]