PotionofPoison_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#87A363]>Poison Potion Pouch
    lore:
    - <empty>
    - <&color[#de5273]>A more efficient way
    - <&color[#de5273]>to store your potions.
    - <empty>
    - <&color[#de5273]>Ensure you uncraft
    - <&color[#de5273]>pouch at a time!
    - <empty>
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjU1NTM4MTIwOWJmOTg5ZThjYWFjM2FlOGQ2YjdlMTkzMzczZjE3MTgwODhmNWRiZjEyMmY3MWY1ZWFmOTBmMCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]

PotionofPoison_Pouch_Uncraft:
    type: item
    debug: false
    material: potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PotionofPoison_Pouch_item
            output_quantity: 9

PotionofPoison_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:PotionofPoison_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[potion[potion_effects=<map[type=INCREASE_DAMAGE;upgraded=false;extended=false]>]]>
