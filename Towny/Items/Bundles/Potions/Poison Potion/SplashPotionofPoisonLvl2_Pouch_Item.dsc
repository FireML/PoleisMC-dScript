SplashPotionofPoisonLvl2_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#87A363]>Poison Potion Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#87A363]>Splash
    - <&F>Duration = <&color[#87A363]>0:21 minutes
    - <&f>Strength = <&color[#87A363]>Level 2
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjJhYzk5MjZkY2ZiNzY0MWExNjIxMjY5MTEyNmUwM2Q5NWQ2NDZhZDM0NWI3NWExOTIwNjFhMWE5MzlkODkwMiJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]|splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]|splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]
            - splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]|splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]|splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]
            - splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]|splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]|splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]

SplashPotionofPoisonLvl2_Pouch_Uncraft:
    type: item
    debug: false
    material: splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: SplashPotionofPoisonLvl2_Pouch_item
            output_quantity: 9

SplashPotionofPoisonLvl2_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]]>:
      - determine passively cancelled
      - take item:SplashPotionofPoisonLvl2_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[splash_potion[potion_effects=<map[type=POISON;upgraded=true;extended=false]>]]>