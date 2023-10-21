Daily_Grind_Item:
  debug: false
  type: item
  material: grindstone
  display name: <&6>The Daily Grind
  lore:
  - <empty>
  - <&6>Wow, 6 days of playtime!
  - <&6>Keep up the grind •ᴗ•
  - <empty>
  enchantments:
  - sharpness:2
  mechanisms:
    custom_model_data: 1

Daily_Grind_Handler:
    type: world
    debug: false
    events:
      on player holds item item:Daily_Grind_Item:
        - stop if:<player.inventory.contains_item[Daily_Grind_Item].not>
        - cast slow duration:infinite amplifier:2
      on player holds item item:!Daily_Grind_Item:
        - stop if:<player.inventory.contains_item[Daily_Grind_Item].not>
        - cast slow remove <player>
      on player inventory slot changes:
      - stop if:<player.inventory.contains_item[Daily_Grind_Item].not>
      - if <player.item_in_hand.script.name.if_null[null]> != Daily_Grind_Item || <player.item_in_offhand.script.name.if_null[null]> != Daily_Grind_Item:
        - cast slow remove <player>
      - if <player.item_in_hand.script.name.if_null[null]> == Daily_Grind_Item || <player.item_in_offhand.script.name.if_null[null]> == Daily_Grind_Item:
        - cast slow duration:infinite amplifier:2
      on player joins:
      - if <player.item_in_hand.script.name.if_null[null]> != Daily_Grind_Item || <player.item_in_offhand.script.name.if_null[null]> != Daily_Grind_Item:
        - cast slow remove <player>
