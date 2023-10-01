LingeringPotionofHarmingLvl1_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#A9656A]>Potion of Harming Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#A9656A]>Lingering
    - <&f>Strength = <&color[#A9656A]>Level 1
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2U2NTMxYjM1YTdhYjRmZDMwYzU5NTQ4YzllYWVjMjk1MmFlNjI4N2ZkMTYzY2UwOTVkZDZjNjBhYTFmODM4NSJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]
            - lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]|lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]
LingeringPotionofHarmingLvl1_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofHarmingLvl1_Pouch_item
            output_quantity: 9

LingeringPotionofHarmingLvl1_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofHarmingLvl1_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=INSTANT_DAMAGE;upgraded=false;extended=false]>]]>