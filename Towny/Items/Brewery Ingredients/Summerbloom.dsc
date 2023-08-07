Summerbloom_Item:
    type: item
    debug: false
    material: echo_shard
    display name: <&3>S<&b>ummerbloom
    lore:
    - <empty>
    - <&8><&l>Brew Ingredient
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
Summerbloom_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:50:
        - if <context.loot_table_id.starts_with[chests/village_]>:
            - determine LOOT:<context.items.include[Summerbloom_Item]>