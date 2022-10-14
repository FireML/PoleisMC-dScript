# Reset Token
# Written by FireML (14/10/2022)
# Resets an item's repairs

ResetToken:
    type: item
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

ResetTokenHandler:
    type: world
    events:
        on player clicks item in inventory with:ResetToken:
        - determine passively cancelled
        - stop if:<context.item.material.name.equals[air]>
        - if <context.item.flag[Repairs]> > 0:
            - inventory flag slot:<context.slot> Repairs:0
            - take cursoritem quantity:1
            - narrate "<server.flag[ServerName]> <&7>» <&b>Successfully reset your item's repairs"
        - else:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This item has never been repaired"