LingeringPotionofWeakness22sec_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&7>Potion of Weakness Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&7>Lingering
    - <&F>Duration = <&7>0:22 minutes
    - <&f>Strength = <&7>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTMzYjYwYTg0YThhOGFlY2JiMTUyZWU3MjE3N2IxOTRlYjRiMGE3N2QwNDAzYzJlZmIzY2JhMDNiZmFhYjg4NSJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]

LingeringPotionofWeakness22sec_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofWeakness22sec_Pouch_item
            output_quantity: 9

LingeringPotionofWeakness22sec_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofWeakness22sec_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=WEAKNESS;upgraded=false;extended=false]>]]>