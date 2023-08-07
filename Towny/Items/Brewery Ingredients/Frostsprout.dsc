Frostsprout_Item:
    type: item
    debug: false
    material: green_dye
    display name: <&a>F<&7>rostsprout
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
  
Frostsprout_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:50:
        - if <context.loot_table_id> == minecraft:chests/igloo_chest:
            - determine LOOT:<context.items.include[Frostsprout_Item]>