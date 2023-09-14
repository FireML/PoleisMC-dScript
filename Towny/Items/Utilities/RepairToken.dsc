# Repair Token
# Written by FireML (23/09/2022)
# Added a Command - FireML (29/08/2023)

Repairs_Command:
    type: command
    name: repairs
    description: Check the repair count on a Custom Item
    usage: /repairs
    permission: poleis.user.repairs
    script:
    - define item <player.item_in_hand>
    - inject repairtoken_repaircount

RepairToken_Item:
    type: item
    debug: false
    material: player_head
    display name: <&d>Repair Token
    lore:
    - <&color[#87ceeb]>Fully repairs a custom item.
    - <empty>
    - <&color[#87ceeb]>Just click the item you want to
    - <&color[#87ceeb]>repair in your inventory!
    - <&a>Single-Use
    - <empty>
    - <&8><&l>Token
    mechanisms:
        custom_model_data: 1
        hides:
        - ENCHANTS
        skull_skin: ewogICJ0aW1lc3RhbXAiIDogMTY4NDYwNjkwMjg4MSwKICAicHJvZmlsZUlkIiA6ICI4Yzk3ZTliY2VjNzQ0ZTAyYmY5ZTM3ZDE4NTJlN2VhNiIsCiAgInByb2ZpbGVOYW1lIiA6ICJGaXJlTUwiLAogICJzaWduYXR1cmVSZXF1aXJlZCIgOiB0cnVlLAogICJ0ZXh0dXJlcyIgOiB7CiAgICAiU0tJTiIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYmRkZDM5MDA5Yjc3MGFhZTRiMDM5OWUwODg1OTI5MWMxNDAxOWQyYmI3MTFiMDI5ZWRlYjQ4ZjNiY2IzNThmYiIKICAgIH0sCiAgICAiQ0FQRSIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjM0MGMwZTAzZGQyNGExMWIxNWE4YjMzYzJhN2U5ZTMyYWJiMjA1MWIyNDgxZDBiYTdkZWZkNjM1Y2E3YTkzMyIKICAgIH0KICB9Cn0=
    enchantments:
    - Unbreaking:10
    flags:
      PreventPlace: true
      PreventEquip: true
    recipes:
        1:
            type: shaped
            input:
            - Diamond|Netherite_Ingot|Diamond
            - Netherite_Ingot|enchanted_book[enchantments=[mending=1]]|Netherite_Ingot
            - Diamond|Netherite_Ingot|Diamond

RepairToken_Handler:
    type: world
    debug: false
    events:
        on player clicks item in inventory with:RepairToken_Item:
        - ratelimit <player> 10t
        - stop if:<context.item.material.name.equals[air]>
        - define item <context.item>
        - if <[item].script.exists> || <[item].is_ecoitem> || <[item].is_ecoarmor>:
            - determine passively cancelled
            - if <[item].flag[Repairs].if_null[0]> == 3:
                - narrate "<&c>This item has reached its repair limit. (3)"
                - narrate "<&color[#87CEEB]>Use a <&6>Reset Token <&color[#87CEEB]>on it to Reset the limit."
                - stop
            - if <[item].durability> > 0:
                - inventory adjust slot:<context.slot> durability:0 destination:<context.clicked_inventory>
                - inventory flag slot:<context.slot> Repairs:++ destination:<context.clicked_inventory>
                - take cursoritem quantity:1
                - narrate "<proc[ServerName]> <&color[#87CEEB]>Successfully repaired your item!"
                - define item <context.clicked_inventory.slot[<context.slot>]>
                - define disableFail true
                - inject repairtoken_repaircount
            - else:
                - narrate "<proc[ServerName]> <&c>This item cannot be repaired."

## Inject or invalid
RepairToken_RepairCount:
    type: task
    debug: false
    script:
    - stop if:<player.exists.not>
    - stop if:<[item].exists.not>
    - define disableFail false if:<[disableFail].exists.not>
    - define disableFail false if:<[disableFail].is_boolean.not>
    - if <[item].script.exists> || <[item].is_ecoitem> || <[item].is_ecoarmor>:
        - define repairs <[item].flag[repairs].if_null[0]>
        - define message "<proc[ServerName]> <&color[#87ceeb]>Item Repair Count: <&a><[repairs]>/3"
        - if <[repairs]> >= 3:
            - define message "<[message]><&nl><&c>Using a Reset Token is recommended."
        - narrate <[message]>
    - else:
        - if <[disableFail].not>:
            - narrate "<proc[ServerName]> <&c>This item is not a custom item."