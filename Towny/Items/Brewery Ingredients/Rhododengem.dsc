Rhododengem_Item:
    type: item
    debug: false
    material: amethyst_shard
    display name: <&5>R<&d>hododengem
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A sparkling dust that glows with a
    - <&7>purple light. These crystals grow
    - <&7>near mob spawners underground
    flags:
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
