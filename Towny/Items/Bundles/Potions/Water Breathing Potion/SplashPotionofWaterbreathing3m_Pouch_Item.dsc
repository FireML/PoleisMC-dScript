SplashPotionofWaterBreating3m_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#98DAC0]>Potion of Water Breathing Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#98DAC0]>Splash
    - <&F>Duration = <&color[#98DAC0]>3:00 minutes
    - <&f>Strength = <&color[#98DAC0]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMWFmODE1MWRlYjM5NTUzMjkyYjlhNjk2NzQ4MzJkZGE4MDAxNzgwY2E5ODE4MGEwNmVhZjliMzY4OTMwYjViYiJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]
            - splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]
            - splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]

SplashPotionofWaterBreating3m_Pouch_Uncraft:
    type: item
    debug: false
    material: splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: SplashPotionofWaterBreating3m_Pouch_item
            output_quantity: 9

SplashPotionofWaterBreating3m_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:SplashPotionofWaterBreating3m_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[splash_potion[potion_effects=<map[type=WATER_BREATHING;upgraded=false;extended=false]>]]>