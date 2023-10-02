LingeringPotionofInvisibility45sec_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#F6F6F6]>Potion of Invisibility Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#F6F6F6]>Lingering
    - <&F>Duration = <&color[#F6F6F6]>0:45 minutes
    - <&f>Strength = <&color[#F6F6F6]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjRlMTVlOWZmYjgxNTEyODAwOWMyMjIyN2UxZWNkOWY4ZGE1NzQ4OTgyMDI1ODE1N2VhMGQ3NDE1OTdjM2ViMyJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]

LingeringPotionofInvisibility45sec_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofInvisibility45sec_Pouch_item
            output_quantity: 9

LingeringPotionofInvisibility45sec_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofInvisibility45sec_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=INVISIBILITY;upgraded=false;extended=false]>]]>