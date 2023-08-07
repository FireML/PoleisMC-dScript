Frogwart_Item:
    type: item
    debug: false
    material: slime_ball
    display name: <&a>F<&d>rogwart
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
  
Frogwart_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/underwater_ruin_small || <context.loot_table_id> == minecraft:chests/underwater_ruin_big:
            - determine LOOT:<context.items.include[Frogwart_Item]>