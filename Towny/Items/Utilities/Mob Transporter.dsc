MobTransporter_Item:
    type: item
    debug: false
    material: cobweb
    display name: <&color[#65e645]>Mob Transporter
    lore:
    - <&a>Right Click to Capture
    - <&a>Shift + Right Click to Release
    flags:
      entity: none
      PreventPlace: true
    mechanisms:
      custom_model_data: 1

MobTransporter_Handler:
    type: world
    debug: false
    events:
        # Save
        on player right clicks entity with:MobTransporter_Item:
        - ratelimit <player> 5t
        - stop if:<context.hand.equals[offhand]>
        - determine passively cancelled
        - if <context.entity.is_mob.not> || <script[MobTransporter_Blacklist].data_key[blocked]> matches <context.entity.name>:
            - narrate "<&color[#65e645]>Mob Transporter <&7>» <&c>This entity cannot be saved"
            - stop
        - if <player.item_in_hand.flag[entity].if_null[null]> == <context.entity>:
            - narrate "<&color[#65e645]>Mob Transporter <&7>» <&c>This entity has already been saved"
            - stop
        - inventory flag slot:hand entity:<context.entity>
        - inventory adjust slot:hand custom_model_data:2
        - inventory adjust slot:hand "display:<&color[#65e645]>Mob Transporter <&7>(<context.entity.translated_name>)"
        - narrate "<&color[#65e645]>Mob Transporter <&7>» <&a>Saved a <context.entity.translated_name>."
        # Teleport
        on player right clicks block with:MobTransporter_Item using:hand:
        - ratelimit <player> 5t
        - stop if:<player.is_sneaking.not>
        - stop if:<context.location.material.advanced_matches[air]>
        - stop if:<player.target.exists>
        - determine passively cancelled
        - if <player.item_in_hand.flag[entity].if_null[null]> matches none|null:
            - narrate "<&color[#65e645]>Mob Transporter <&7>» <&c>Your Mob Transporter has no saved entity"
            - stop
        - teleport <player.item_in_hand.flag[entity]> <context.relative>
        - inventory flag slot:hand entity:none
        - inventory adjust slot:hand custom_model_data:1
        - inventory adjust slot:hand "display:<&color[#65e645]>Mob Transporter"
        - narrate "<&color[#65e645]>Mob Transporter <&7>» <&a>Teleported the <context.item.flag[entity].translated_name>"

MobTransporter_Blacklist:
    type: data
    debug: false
    blocked:
    - ender_dragon
    - wither
    - wither_skeleton
    - warden
    - elder_guardian
    - shulker