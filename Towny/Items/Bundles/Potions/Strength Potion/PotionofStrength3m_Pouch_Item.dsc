PotionofStrength3m_Pouch_item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#FFC700]>Potion of Strength Pouch
    lore:
    - <empty>
    - <&f>Potion type = <&color[#FFC700]>Regular
    - <&F>Duration = <&color[#FFC700]>3:00 minutes
    - <&f>Strength = <&color[#FFC700]>Normal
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDlmNDBlZjc3ZmYzMzlhN2MzYWNhOGVlYWRmMTVlNjMyYmU2YzI1NzRlNmNiYTJlNzFjMmNjNzBkYzNiYmU2NCJ9fX0
    recipes:
        1:
            type: shaped
            input:
            - potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]
            - potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]|potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]

PotionofStrength3m_Pouch_Uncraft:
    type: item
    debug: false
    material: potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PotionofStrength3m_Pouch_item
            output_quantity: 9

PotionofStrength3m_Pouch_Handler:
  type: world
  events:
    on player crafts potion:
    - determine cancelled if:<context.click_type.equals[LEFT].not>
    - if <context.item.with[quantity=1]> == <item[potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]]>:
      - determine passively cancelled
      - take item:PotionofStrength3m_Pouch_item quantity:1 from:<context.inventory>
      - repeat 9:
        - give to:<player.inventory> <item[potion[potion_effects=<map[type=STRENGTH;upgraded=false;extended=false]>]]>