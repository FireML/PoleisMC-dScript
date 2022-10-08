# Repair Token
# Written by FireML (23/09/2022)

RepairToken:
    type: item
    material: player_head
    display name: <&d>Repair Token
    lore:
    - <&b>Click an item with this to repair it!
    mechanisms:
        custom_model_data: 1
        hides:
        - ENCHANTS
    enchantments:
    - Unbreaking:10
    recipes:
        1:
            type: shaped
            recipe_id: repairtoken
            input:
            - Diamond|Diamond|Diamond
            - Diamond|Emerald|Diamond
            - Diamond|Diamond|Diamond

RepairTokenUsage:
    type: world
    events:
        on player clicks item in inventory with:RepairToken:
        - determine passively cancelled
        - if <context.item.durability> > 0:
            - inventory adjust slot:<context.slot> durability:0
            - take cursoritem quantity:1
            - narrate "<server.flag[ServerName]> <&7>» <&b>Successfully repaired your item!"
        - else:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item cannot be repaired."