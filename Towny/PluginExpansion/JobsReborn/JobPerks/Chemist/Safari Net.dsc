Chemist_SafariNet_Item:
    type: item
    debug: false
    material: string
    display name: <&color[#65e645]>Safari Net <&7>(Empty)
    lore:
    - <&color[#87ceeb]>Right Click to Capture
    - <&color[#87ceeb]>Shift + Right Click to Release
    - <&a>Remaining Uses: 10 / 10
    - <empty>
    - <&color[#0de2e8]>Capturing & releasing entities
    - <&color[#0de2e8]>will remove all their stats!
    flags:
      entity: none
      PreventPlace: true
      permission: poleis.jobperk.chemist.0
      uuid: <util.random.duuid>
    mechanisms:
      custom_model_data: 201
      hides:
      - ENCHANTS
    enchantments:
    - unbreaking:10
    recipes:
        1:
            type: shaped
            input:
            - cobweb|ender_eye|cobweb
            - ender_eye|slime_block|ender_eye
            - cobweb|ender_eye|cobweb

Chemist_SafariNet_Handler:
    type: world
    debug: false
    events:
        # Crafting
        on player crafts Chemist_SafariNet_Item:
        - if <context.click_type> != LEFT:
          - determine cancelled
        # Capture
        on player right clicks entity with:Chemist_SafariNet_Item permission:poleis.jobperk.chemist.0:
        - ratelimit <player> 5t
        - stop if:<context.hand.equals[offhand]>
        - determine passively cancelled
        - flag <player> safarinet.norepeats expire:5t
        - if <proc[isresidentofsettlement_proc].context[<context.entity.location>|<player>].not> || <context.entity.is_mob.not> || <context.entity.has_flag[from_spawner]> || <context.entity.is_aware.not> || <context.entity.has_ai.not> || <script[Chemist_SafariNet_Blacklist].data_key[blocked].contains[<context.entity.entity_type>]>:
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>This entity cannot be captured"
            - stop
        - if <player.item_in_hand.flag[entity].exists.not> || <player.item_in_hand.flag[entity]> != none:
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>You already have a captured entity"
            - stop
        - inventory flag slot:hand entity:<context.entity.entity_type>
        - inventory flag slot:hand mob_name:<context.entity.custom_name.if_null[]>
        - inventory flag slot:hand mob_color:<context.entity.color.if_null[]>
        - inventory flag slot:hand uses:++
        - inventory adjust slot:hand custom_model_data:202
        - inventory adjust slot:hand "lore:<&color[#87ceeb]>Right Click to Capture|<&color[#87ceeb]>Shift + Right Click to Release|<&a>Remaining Uses: <element[9].sub[<context.item.flag[uses].if_null[0]>]> / 10"
        - inventory adjust slot:hand "display:<&color[#65e645]>Safari Net <&7>(<context.entity.translated_name>)"
        - narrate "<&color[#65e645]>Safari Net <&7>» <&color[#87CEEB]>Captured a <context.entity.translated_name>."
        - remove <context.entity>
        # Release
        on player right clicks block with:Chemist_SafariNet_Item using:hand flagged:!safarinet.norepeats permission:poleis.jobperk.chemist.0:
        - ratelimit <player> 5t
        - stop if:<player.is_sneaking.not>
        - stop if:<context.location.exists.not>
        - stop if:<context.location.material.name.equals[air]>
        - stop if:<player.target.exists>
        - determine passively cancelled
        - if <player.item_in_hand.flag[entity].if_null[null]> matches none|null:
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>Your Safari Net has no captured entity"
            - stop
        - if <proc[isresidentofsettlement_proc].context[<context.location>|<player>].not>:
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>You cannot release an entity here!"
            - stop
        - spawn <player.item_in_hand.flag[entity]> <context.relative.center> save:sn_mob
        - adjust <entry[sn_mob].spawned_entity> custom_name:<player.item_in_hand.flag[mob_name]>
        - adjust <entry[sn_mob].spawned_entity> color:<player.item_in_hand.flag[mob_color]>
        - inventory flag slot:hand entity:none
        - inventory adjust slot:hand custom_model_data:201
        - inventory adjust slot:hand "display:<&color[#65e645]>Safari Net <&7>(Empty)"
        - narrate "<&color[#65e645]>Safari Net <&7>» <&color[#87CEEB]>Released the <entity[<context.item.flag[entity]>].translated_name>"
        - if <context.item.flag[uses].if_null[0]> >= 10:
            - take iteminhand
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>Your Safari Net broke!"

Chemist_SafariNet_Blacklist:
    type: data
    debug: false
    blocked:
    - ender_dragon
    - wither
    - wither_skeleton
    - warden
    - elder_guardian
    - shulker
