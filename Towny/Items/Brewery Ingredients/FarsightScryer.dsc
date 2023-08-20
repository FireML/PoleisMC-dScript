FarsightScryer_Item:
    type: item
    debug: false
    material: glass_pane
    display name: <&4>F<&7>arsight <&4>S<&7>cryer
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A magical spyglass able to view
    - <&7>far off locations, they are
    - <&7>kept in ancient libraries
    flags:
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
FarsightScryer_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/stronghold_library:
            - determine LOOT:<context.items.include[FarsightScryer_Item]>
