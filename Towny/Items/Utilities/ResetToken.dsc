# Reset Token
# Written by FireML (14/10/2022)
# Resets an item's repair value

ResetToken:
    type: item
    debug: false
    material: player_head
    display name: <&6>Reset Token
    lore:
    - <&b>Click an item with this to reset its Repairs!
    mechanisms:
        custom_model_data: 1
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

ResetTokenHandler:
    type: world
    debug: false
    events:
        on player clicks item in inventory with:ResetToken:
        - ratelimit <player> 10t
        - stop if:<context.item.material.name.equals[air]>
        - determine passively cancelled
        - if <context.cursor_item.has_flag[LevelUnlocked].not> || <context.cursor_item.has_flag[JobType].not>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item doesn't seem to have an Unlock Level.<&nl>Please contact an admin immediately."
            - stop
        - if <player.job[<context.cursor_item.flag[JobType]>].level.if_null[0]> >= <context.cursor_item.flag[LevelUnlocked]>:
            - if <context.item.flag[Repairs].if_null[0]> > 0:
                - inventory flag slot:<context.slot> Repairs:0
                - take cursoritem quantity:1
                - narrate "<server.flag[ServerName]> <&7>» <&b>Successfully reset your item's repairs"
            - else:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This item has never been repaired"