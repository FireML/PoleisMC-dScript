TachyonDrive_Item:
    type: item
	debug: false
    material: music_disc_5
    display name: <&b>T<&7>achyon <&b>D<&7>rive
    lore:
	- <empty>
    - <&8><&l>Brew Ingredient
    flags:
        PreventUse: true
        PreventPlace: true
        PreventEntityUse: true
	enchantments:
    - unbreaking:10
    mechanisms:
        hides: enchants
  
TachyonDrive_Handler:
    type: world
	debug: false
    events:
        on loot generates for:chest chance:25:
        - if <context.loot_table_id> == minecraft:chests/end_city_treasure:
            - determine LOOT:<context.items.include[TachyonDrive_Item]>