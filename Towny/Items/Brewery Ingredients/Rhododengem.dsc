Rhododengem_Item:
    type: item
    debug: false
    material: ender_eye
    display name: <&5>R<&d>hododengem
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
  
Rhododengem_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/dungeon:
            - determine LOOT:<context.items.include[Rhododengem_Item]>