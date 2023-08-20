WhisperPearls_Item:
    type: item
    debug: false
    material: prismarine_crystals
    display name: <&b>W<&f>hisper <&b>P<&f>earls
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>Translucent gemstones which
    - <&7>give off a faint light. They were
    - <&7>treasured by the miners of old
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
WhisperPearls_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/abandoned_mineshaft:
            - determine LOOT:<context.items.include[WhisperPearls_Item]>
