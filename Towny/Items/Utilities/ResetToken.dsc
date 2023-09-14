# Reset Token
# Written by FireML (14/10/2022)
# Resets an item's repair count

ResetToken_Item:
    type: item
    debug: false
    material: player_head
    display name: <&6>Reset Token
    lore:
    - <&color[#87ceeb]>Resets the repair limit of a custom item.
    - <empty>
    - <&color[#87ceeb]>Just click the item you want to
    - <&color[#87ceeb]>reset in your inventory!
    - <&a>Single-Use
    - <empty>
    - <&8><&l>Token
    mechanisms:
        custom_model_data: 2
        hides:
        - ENCHANTS
        skull_skin: ewogICJ0aW1lc3RhbXAiIDogMTY4NDYwNzU4MjE0OSwKICAicHJvZmlsZUlkIiA6ICI4Yzk3ZTliY2VjNzQ0ZTAyYmY5ZTM3ZDE4NTJlN2VhNiIsCiAgInByb2ZpbGVOYW1lIiA6ICJGaXJlTUwiLAogICJzaWduYXR1cmVSZXF1aXJlZCIgOiB0cnVlLAogICJ0ZXh0dXJlcyIgOiB7CiAgICAiU0tJTiIgOiB7CiAgICAgICJ1cmwiIDogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTVjMGRlYjVjYmM4YWFkZDhmNDhkZjY4YWY0MWVkMjNkZWY4MDNlYjc1NzYyYWM5N2ViNDNiNGI5Y2YxZWE5NSIsCiAgICAgICJtZXRhZGF0YSIgOiB7CiAgICAgICAgIm1vZGVsIiA6ICJzbGltIgogICAgICB9CiAgICB9LAogICAgIkNBUEUiIDogewogICAgICAidXJsIiA6ICJodHRwOi8vdGV4dHVyZXMubWluZWNyYWZ0Lm5ldC90ZXh0dXJlLzIzNDBjMGUwM2RkMjRhMTFiMTVhOGIzM2MyYTdlOWUzMmFiYjIwNTFiMjQ4MWQwYmE3ZGVmZDYzNWNhN2E5MzMiCiAgICB9CiAgfQp9
    enchantments:
    - Unbreaking:10
    flags:
      PreventPlace: true
      PreventEquip: true

ResetToken_Handler:
    type: world
    debug: false
    events:
        on player clicks item in inventory with:ResetToken_Item:
        - ratelimit <player> 10t
        - stop if:<context.item.material.name.equals[air]>
        - if <context.item.script.exists> || <context.item.all_raw_nbt.get[PublicBukkitValues].keys.parse[starts_with[eco]].contains[true].if_null[false]>:
            - determine passively cancelled
            - if <context.item.flag[Repairs].if_null[0]> > 0:
                - inventory flag slot:<context.slot> Repairs:0
                - take cursoritem quantity:1
                - narrate "<proc[ServerName]> <&color[#87CEEB]>Successfully reset your item's repairs"
            - else:
                - narrate "<proc[ServerName]> <&c>This item has never been repaired"