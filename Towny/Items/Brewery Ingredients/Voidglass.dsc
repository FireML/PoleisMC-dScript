Voidglass_Item:
    type: item
    debug: false
    material: echo_shard
    display name: <&1>V<&8>oidglass
    lore:
    - <empty>
    - <&8>Brew Ingredient
    - <&7>A shard of glass which glows
    - <&7>sickly green, it warns that
    - <&7>sunken treasure may be cursed
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
    enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
Voidglass_Handler:
    type: world
    debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/shipwreck_treasure:
            - determine LOOT:<context.items.include[Voidglass_Item]>
