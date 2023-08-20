ChorusCrystal_Item:
    type: item
    debug: false
    material: amethyst_shard
    display name: <&5>C<&d>horus <&5>C<&d>rystal
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A glowing shard of a purple
    - <&7>gemstone coveted by the lost
    - <&7>denizens of End Cities
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
ChorusCrystal_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:12.5:
        - if <context.loot_table_id> == minecraft:chests/end_city_treasure:
            - determine LOOT:<context.items.include[ChorusCrystal_Item]>
