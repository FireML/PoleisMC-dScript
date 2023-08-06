AbyssalEye_Item:
    type: item
    debug: false
    material: heart_of_the_sea
    display name: <&b>A<&3>byssal <&b>E<&3>ye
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
  
AbyssalEye_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/shipwreck_treasure:
            - determine LOOT:<context.items.include[AbyssalEye_Item]>