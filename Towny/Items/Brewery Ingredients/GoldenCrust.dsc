GoldenCrust_Item:
    type: item
    debug: false
    material: honeycomb
    display name: <&8>G<&6>olden <&8>C<&6>rust
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>The pure golden scales of an
    - <&7>ancient hellish creature which
    - <&7>swam beneath Nether Fortresses
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
GoldenCrust_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:12.5:
        - if <context.loot_table_id> == minecraft:chests/ruined_portal:
            - determine LOOT:<context.items.include[GoldenCrust_Item]>
