PotionofSlowFalling_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#F3CFB9]>Potion of Slow Falling Pouch
    lore:
    - <empty>
    - <&color[#de5273]>A more efficient way
    - <&color[#de5273]>to store your potions.
    - <empty>
    - <&color[#de5273]>Ensure you uncraft
    - <&color[#de5273]>one pouch at a time!
    - <empty>
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDM2MjllODZhZmRiNTgyZGI4MjM1MzI3NDQ5NTczMTNmYzI2YjYyMTk0ODI5YzhkM2Y4MTRjODAyODk2YjIifX19
    recipes:
        1:
            type: shaped
            input:
            - potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]

PotionofSlowFalling_Pouch_Uncraft:
    type: item
    debug: false
    material: potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PotionofSlowFalling_Pouch_item
            output_quantity: 9

PotionofSlowFalling_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:PotionofSlowFalling_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=false]>]]>
