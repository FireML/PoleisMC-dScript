# Reset Token
# Written by FireML (14/10/2022)
# Resets an item's repair count

ResetToken_Item:
    type: item
    debug: false
    material: player_head
    display name: <&6>Reset Token
    lore:
    - <&b>Click an item with this to reset its Repair Count!
    - <&7><&o>The Repair Count is increased by Repair Tokens
    mechanisms:
        custom_model_data: 2
        hides:
        - ENCHANTS
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDJjM2Q3MzE3NzA3OTdlMTdhYmNiMTRhZTBmYzlkOWUwNjhkZWI3NDlkZGRiOTI1MDFjMGY2MTQ1NzY5ZTI1YyJ9fX0=
    enchantments:
    - Unbreaking:10
    flags:
      JobType: Wizard
      LevelUnlocked: 30
      PreventPlace: true
      PreventEquip: true

ResetToken_Handler:
    type: world
    debug: false
    events:
        on player clicks item in inventory with:ResetToken_Item:
        - ratelimit <player> 10t
        - stop if:<context.item.material.name.equals[air]>
        - if <context.item.script.exists> || <context.item.all_raw_nbt.get[PublicBukkitValues].keys.parse[starts_with[eco]].contains[true]>:
            - determine passively cancelled
            - if <context.item.flag[Repairs].if_null[0]> > 0:
                - inventory flag slot:<context.slot> Repairs:0
                - take cursoritem quantity:1
                - narrate "<server.flag[ServerName]> <&7>» <&b>Successfully reset your item's repairs"
            - else:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This item has never been repaired"