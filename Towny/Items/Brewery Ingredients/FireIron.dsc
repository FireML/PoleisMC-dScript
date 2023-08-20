FireIron_Item:
    type: item
    debug: false
    material: netherite_scrap
    display name: <&6>F<&c>ire <&6>I<&c>ron
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A metal which feels red hot
    - <&7>to touch, it is hoarded by
    - <&7>piglins in bastions
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
FireIron_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:50:
        - if <context.loot_table_id> == minecraft:chests/bastion_generic:
            - determine LOOT:<context.items.include[FireIron_Item]>
