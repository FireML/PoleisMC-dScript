AbyssalEye_Item:
    type: item
    debug: false
    material: heart_of_the_sea
    display name: <&b>A<&3>byssal <&b>E<&3>ye
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A magical sphere believed by
    - <&7>sailors to grant luck when
    - <&7>upon the waves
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
