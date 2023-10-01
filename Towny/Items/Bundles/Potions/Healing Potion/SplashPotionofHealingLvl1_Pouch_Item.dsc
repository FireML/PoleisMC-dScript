SplashPotionofHealingLvl1_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#F82423]>Potion of Healing Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#F82423]>Splash
    - <&f>Strength = <&color[#F82423]>Level 1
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmI0YTVjMjlkOTAxNzIxODUxZDg4NjhiOTA3NWY0OWM0NzZhODk0MDk4YzdlZjI2NjU4MTNjNTUyYmJjOWFkZCJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]
            - splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]
            - splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]
SplashPotionofHealingLvl1_Pouch_Uncraft:
    type: item
    debug: false
    material: splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: SplashPotionofHealingLvl1_Pouch_item
            output_quantity: 9

SplashPotionofHealingLvl1_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:SplashPotionofHealingLvl1_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[splash_potion[potion_effects=<map[type=INSTANT_HEAL;upgraded=false;extended=false]>]]>