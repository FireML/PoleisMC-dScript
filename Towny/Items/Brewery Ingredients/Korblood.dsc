Korblood_Item:
    type: item
    debug: false
    material: dragon_breath
    display name: <&4>K<&8>orblood
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>The lifeblood of a long dead
    - <&7>warlord who rallied raiders to
    - <&7>pillage foolish travellers
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
        PreventConsume: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
        color: red
  
Korblood_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/pillager_outpost:
            - determine LOOT:<context.items.include[Korblood_Item]>
