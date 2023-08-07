Solamber_Item:
    type: item
    debug: false
    material: copper_ingot
    display name: <&6>S<&7>olamber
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
  
Solamber_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:12.5:
        - if <context.loot_table_id> == minecraft:chests/desert_temple:
            - determine LOOT:<context.items.include[Solamber_Item]>