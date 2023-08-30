GoldenTimepiece_Item:
    type: item
    debug: false
    material: magma_cream
    display name: <&e>G<&6>olden <&e>O<&6>rb
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A magical golden orb crafted
    - <&7>by ancient sorcerors of the
    - <&7>eerie woodland mansions
    flags:
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
GoldenTimepiece_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:50:
        - if <context.loot_table_id> == minecraft:chests/woodland_mansion:
            - determine LOOT:<context.items.include[GoldenTimepiece_Item]>
