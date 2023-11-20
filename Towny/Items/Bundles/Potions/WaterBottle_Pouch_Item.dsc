WaterBottle_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#0082ff]>Water Bottle Pouch Item
    lore:
    - <empty>
    - <&color[#de5273]>A more efficient way
    - <&color[#de5273]>to store your water bottles.
    - <empty>
    - <&color[#de5273]>Ensure you uncraft
    - <&color[#de5273]>one pouch at a time!
    - <empty>
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjU0M2JiZDkwNTcxYjFlMzVhYTAzOWE1ZWJhZDY1ZjQxNDI3YzhiODg3MWRkZjc2NzU4MGYzYTViMTAyMmZiZiJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]
WaterBottle_Pouch_Uncraft:
    type: item
    debug: false
    material: potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: WaterBottle_Pouch_item
            output_quantity: 9

WaterBottle_Pouch_Handler:
  type: world
  debug: false
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:WaterBottle_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[potion[potion_effects=<map[type=WATER;upgraded=false;extended=false]>]]>