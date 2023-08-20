Wyrmheart_Item:
    type: item
    debug: false
    material: red_dye
    display name: <&4>W<&d>yrmheart
    lore:
    - <empty>
    - <&8><&l>Brew Ingredient
    - <&7>The bloody heart of a beastly
    - <&7>wyrm, once inhabitants of the
    - <&7>ruined nether fortresses
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
Wyrmheart_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/nether_fortress:
            - determine LOOT:<context.items.include[Wyrmheart_Item]>
