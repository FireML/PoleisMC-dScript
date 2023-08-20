Summerbloom_Item:
    type: item
    debug: false
    material: blue_orchid
    display name: <&3>S<&b>ummerbloom
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A rare blue flower which only
    - <&7>blossoms on the summer solstice,
    - <&7>it is kept in villagers homes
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
