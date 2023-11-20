LingeringPotionofFireResistance45sec_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#FF9900]>Lingering Potion of Fire Resistance Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#FF9900]>Lingering
    - <&F>Duration = <&color[#FF9900]>0:45 minutes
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzU3NDc2NmUzZGVjNDkwNGZhNWFhMTU5MjA4ZGFlYzExYzYzYzVlMzI2MTU3YzM2NWViMTY5MDFiNjFmNjQ1YiJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]

LingeringPotionofFireResistance45sec_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofFireResistance45sec_Pouch_item
            output_quantity: 9

LingeringPotionofFireResistance45sec_Pouch_Handler:
  type: world
  debug: false
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofFireResistance45sec_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=FIRE_RESISTANCE;upgraded=false;extended=false]>]]>