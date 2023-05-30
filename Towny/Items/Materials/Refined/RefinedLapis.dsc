RefinedLapis_Item:
    type: item
    debug: false
    material: lapis_lazuli
    display name: <&9>Refined Lapis
    lore:
    - <empty>
    - <&9>An improved form of Lapis
    - <&7><&o>Used to make Tier Shards
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: ENCHANTS
        custom_model_data: 1
    recipes:
        1:
           type: smithing
           base: MoltenLapis_Item
           upgrade: potion[potion_effects=[type=water]]