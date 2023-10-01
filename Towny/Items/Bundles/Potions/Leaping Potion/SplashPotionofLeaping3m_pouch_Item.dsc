SplashPotionofLeaping3m_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#FDFF84]>Potion of Leaping Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#FDFF84]>Splash
    - <&F>Duration = <&color[#FDFF84]>3:00 minutes
    - <&f>Strength = <&color[#FDFF84]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGRhMTUxYTQ2OWQzMjA2ZWUwNmFkZTczMWFmZDNjZDE1N2I1ZmI0Nzg5OTdiY2Y5MGMyNDBiMGJkNmMyNjliYyJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]
            - splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]
            - splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]|splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]

SplashPotionofLeaping3m_Pouch_Uncraft:
    type: item
    debug: false
    material: splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: SplashPotionofLeaping3m_Pouch_item
            output_quantity: 9

SplashPotionofLeaping3m_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:SplashPotionofLeaping3m_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[splash_potion[potion_effects=<map[type=JUMP;upgraded=false;extended=false]>]]>