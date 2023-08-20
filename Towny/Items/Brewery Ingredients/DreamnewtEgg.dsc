DreamnewtEgg_Item:
    type: item
    debug: false
    material: turtle_egg
    display name: <&2>D<&3>reamnewt <&2>E<&3>gg
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A misshapen egg of a colorful
    - <&7>forest newt. They were collected
    - <&7>by ancient jungle mystics
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
DreamnewtEgg_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/jungle_temple_dispenser:
            - determine LOOT:<context.items.include[DreamnewtEgg_Item]>
