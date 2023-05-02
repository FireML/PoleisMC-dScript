# Repair Token
# Written by FireML (23/09/2022)

RepairToken_Item:
    type: item
    debug: false
    material: player_head
    display name: <&d>Repair Token
    lore:
    - <&b>Click an item with this to repair it!
    mechanisms:
        custom_model_data: 1
        hides:
        - ENCHANTS
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTY5ZDY4MTAxZGY2MjkzM2IyM2QxYzgyMzQwYTc2MGVhNzdmMjBhZGExNGFmZjdiODBiNDdhNTdlYzI5MGMzOCJ9fX0=
    enchantments:
    - Unbreaking:10
    flags:
      JobType: Blacksmith
      LevelUnlocked: 30
      PreventPlace: true
      PreventEquip: true
    recipes:
        1:
            type: shaped
            recipe_id: repairtoken
            input:
            - Diamond|Diamond|Diamond
            - Diamond|Emerald|Diamond
            - Diamond|Diamond|Diamond

RepairToken_Handler:
    type: world
    debug: false
    events:
        on player clicks item in inventory with:RepairToken_Item:
        - ratelimit <player> 10t
        - stop if:<context.item.material.name.equals[air]>
        - if <context.item.script.exists> || <context.item.all_raw_nbt.get[PublicBukkitValues].if_null[<map>].keys.parse[starts_with[eco]].contains[true]>:
            - determine passively cancelled
            - if <context.item.flag[Repairs].if_null[0]> == <context.item.flag[MaxRepairs].if_null[1]>:
                - narrate "<&c>This item has reached its repair limit. (<context.item.flag[MaxRepairs]>)"
                - narrate "<&b>Use a <&6>Reset Token <&b>on it to Reset the limit."
                - stop
            - if <context.item.durability> > 0:
                - inventory adjust slot:<context.slot> durability:0
                - inventory flag slot:<context.slot> Repairs:++
                - take cursoritem quantity:1
                - narrate "<server.flag[ServerName]> <&7>» <&b>Successfully repaired your item!"
            - else:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This item cannot be repaired."