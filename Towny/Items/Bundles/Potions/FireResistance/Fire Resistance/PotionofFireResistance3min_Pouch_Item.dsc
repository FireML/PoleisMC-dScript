PotionofFireResistance3min_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#FF9900]>Potion of Fire Resistance Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#FF9900]>Regular
    - <&F>Duration = <&color[#FF9900]>3:00 minutes
    - <&f>Strength = <&color[#FF9900]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTBhNjQ0NDdkNGI3N2U1ZTEwNTU2MWM3MjgyMTZlNjAwNjE3ZmI0Zjg1N2YxYTE1MGY1MmM5MTdhODVjYTc0MyJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]

PotionofFireResistance3min_Pouch_Uncraft:
    type: item
    debug: false
    material: potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PotionofFireResistance3min_Pouch_item
            output_quantity: 9

PotionofFireResistance3min_Pouch_Handler:
  type: world
  debug: false
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:PotionofFireResistance3min_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]]>