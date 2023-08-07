Voidglass_Item:
    type: item
    debug: false
    material: echo_shard
    display name: <&1>V<&8>oidglass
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
  
Voidglass_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:12.5:
        - if <context.loot_table_id> == undetermined:
            - determine LOOT:<context.items.include[Voidglass_Item]>