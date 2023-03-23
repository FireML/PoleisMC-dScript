SafariNet_Item:
    type: item
    debug: false
    material: cobweb
    display name: <&color[#65e645]>Safari Net <&7>(Empty)
    lore:
    - <&a>Right Click to Capture
    - <&a>Left Click to Release
    flags:
      entity: none
      PreventPlace: true

SafariNet_Handler:
    type: world
    debug: false
    events:
        # Capture
        on player right clicks entity with:SafariNet_Item:
        - ratelimit <player> 5t
        - if <context.hand> == mainhand:
            - if <context.item.flag[entity].if_null[null]> matches !none|!null:
                - narrate "<&color[#65e645]>Safari Net <&7>» <&c>Your Safari Net already has a captured entity"
                - stop
            - determine passively cancelled
            - inventory flag slot:hand entity:<context.entity>
            - inventory adjust slot:hand "display:<&color[#65e645]>Safari Net <&7>(<context.entity.translated_name>)"
            - inventory adjust slot:hand custom_model_data:2
            - narrate "<&color[#65e645]>Safari Net <&7>» <&a>Captured a <context.entity.translated_name>"
            - flag <context.entity> NoDrops
            - kill <context.entity>
        # No Drops
        on entity dies:
        - if <context.entity.has_flag[NoDrops]>:
            - determine passively NO_DROPS
            - determine NO_XP
        # Undo Flag
        on entity_flagged:PreventNetRepeat spawns:
        - wait 5t
        - flag <context.entity> PreventNetRepeat:!
        # Release
        on player left clicks block with:SafariNet_Item using:hand type:!air:
        - ratelimit <player> 5t
        - if <context.location.material> matches air:
            - stop
        - if <context.item.flag[entity].if_null[null]> matches none|null:
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>Your Safari Net has no captured entity"
            - stop
        - determine passively cancelled
        - inventory flag slot:hand entity:none
        - inventory adjust slot:hand "display:<&color[#65e645]>Safari Net <&7>(Empty)"
        - inventory adjust slot:hand custom_model_data:1
        - narrate "<&color[#65e645]>Safari Net <&7>» <&a>Released the <context.item.flag[entity].translated_name>"
        - spawn <context.item.flag[entity]> <player.cursor_on.up> save:ent
        - adjust <entry>