Get_Bread_Item:
  debug: false
  type: item
  material: bread
  display name: <&6>Get this bread!
  lore:
  - <empty>
  - <&6>Let's gooo!!
  - <&6>Over 12 days of
  - <&6>playtime, congrats! •ᴗ•
  - <empty>
  enchantments:
  - unbreaking:2
  mechanisms:
    custom_model_data: 1

Get_Bread_Handler:
    type: world
    debug: false
    events:
      on player holds item item:Get_Bread_Item:
        - stop if:<player.inventory.contains_item[Get_Bread_Item].not>
        - cast slow duration:infinite amplifier:2
      on player holds item item:!Get_Bread_Item:
        - cast slow remove <player>
        - stop if:<player.inventory.contains_item[Get_Bread_Item].not>
      on player inventory slot changes:
      - stop if:<player.inventory.contains_item[Get_Bread_Item].not>
      - if <player.item_in_hand.script.name.if_null[null]> != Get_Bread_Item && <player.item_in_offhand.script.name.if_null[null]> != Get_Bread_Item:
        - cast slow remove <player>
      - if <player.item_in_hand.script.name.if_null[null]> == Get_Bread_Item && <player.item_in_offhand.script.name.if_null[null]> == Get_Bread_Item:
        - cast slow duration:infinite amplifier:2
      on player joins:
      - if <player.item_in_hand.script.name.if_null[null]> != Get_Bread_Item && <player.item_in_offhand.script.name.if_null[null]> != Get_Bread_Item:
        - cast slow remove <player>
