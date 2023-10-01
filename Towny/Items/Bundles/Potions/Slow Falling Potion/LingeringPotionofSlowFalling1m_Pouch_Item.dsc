LingeringPotionofSlowFalling1m_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#F3CFB9]>Potion of Slow Falling Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#F3CFB9]>Lingering
    - <&F>Duration = <&color[#F3CFB9]>1:00 minutes
    - <&f>Strength = <&color[#F3CFB9]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWM0ODVhYzMzZWNlZWRiZjU5NTdhYzNmMWQ2OGVlZWFjNjVkMjM1ZGI4ZWM3MjBlNzQxNmViODkzYWMxYjdhZSJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]|lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]|lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]
            - lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]|lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]|lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]
            - lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]|lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]|lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]

LingeringPotionofSlowFalling1m_Pouch_Uncraft:
    type: item
    debug: false
    material: lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: LingeringPotionofSlowFalling1m_Pouch_item
            output_quantity: 9

LingeringPotionofSlowFalling1m_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]]>:
      - determine passively cancelled
      - take item:LingeringPotionofSlowFalling1m_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[lingering_potion[potion_effects=<map[type=SLOW_FALLING;upgraded=false;extended=true]>]]>