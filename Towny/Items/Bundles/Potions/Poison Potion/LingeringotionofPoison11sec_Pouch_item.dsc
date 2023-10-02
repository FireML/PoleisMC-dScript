LingeringPotionofPoison11sec_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#87A363]>Poison Potion Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#87A363]>Lingering
    - <&F>Duration = <&color[#87A363]>0:11 minutes
    - <&f>Strength = <&color[#87A363]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMWNkZTUxNGFmYTE5NGQ1Y2JkMDQ3N2MwNWI3Y2IxODVmZjFkZmZkMGMyZmFkZmFlMWE1YmI4MDY0ODU2Yzg5MiJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]

LingeringPotionofPoison11sec_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofPoison11sec_Pouch_item
            output_quantity: 9

LingeringPotionofPoison11sec_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofPoison11sec_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=POISON;upgraded=false;extended=false]>]]>