GoldenTimepiece_Item:
    type: item
    debug: false
    material: clock
    display name: <&e>G<&6>olden <&e>T<&6>imepiece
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
  
GoldenTimepiece_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:50:
        - if <context.loot_table_id> == minecraft:chests/woodland_mansion:
            - determine LOOT:<context.items.include[GoldenTimepiece_Item]>