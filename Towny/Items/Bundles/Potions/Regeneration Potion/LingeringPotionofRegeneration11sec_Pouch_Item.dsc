LingeringPotionofRegeneration11sec_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#CD5CAB]>Potion of Regeneration Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#CD5CAB]>Lingering
    - <&F>Duration = <&color[#CD5CAB]>0:11 minutes
    - <&f>Strength = <&color[#CD5CAB]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMmFkMmRjMTBjMTkwODNkMmI0OTI3MDYyYWU2MzQxMTE1ZTI1MmQ4NDExYzY3MjUxNjMxNjZhOTk3MzA4ZjQzZCJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]

LingeringPotionofRegeneration11sec_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofRegeneration11sec_Pouch_item
            output_quantity: 9

LingeringPotionofRegeneration11sec_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofRegeneration11sec_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=REGEN;upgraded=false;extended=false]>]]>