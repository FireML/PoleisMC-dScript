SafariNet_Item:
    type: item
    debug: false
    material: cobweb
    display name: <&color[#65e645]>Safari Net <&7>(Empty)
    flags:
      entity: none
      PreventPlace: true

SafariNet_Handler:
    type: world
    debug: false
    events:
        # Capture
        on player right clicks entity with:SafariNet_Item:
        - ratelimit <player> 1t
        - if <context.hand> == mainhand:
            - if <context.item.flag[entity].if_null[null]> matches !none|!null:
                - narrate "<&color[#65e645]>Safari Net <&7>» <&c>Your Safari Net already has a captured entity"
                - stop
            - inventory flag slot:hand entity:<context.entity>
            - inventory adjust slot:hand "display:<&color[#65e645]>Safari Net <&7>(<context.entity.translated_name>)"
            - inventory adjust slot:hand custom_model_data:2
            - narrate "<&color[#65e645]>Safari Net <&7>» <&a>Captured a <context.entity.translated_name>"
            - kill <context.entity>
        # Release
        on player right clicks block with:SafariNet_Item using:hand type:!air:
        - ratelimit <player> 1t
        - if <context.location.material> matches air:
            - stop
        - if <context.item.flag[entity].if_null[null]> matches none|null:
            - narrate "<&color[#65e645]>Safari Net <&7>» <&c>Your Safari Net has no captured entity"
            - stop
        - inventory flag slot:hand entity:none
        - inventory adjust slot:hand "display:<&color[#65e645]>Safari Net <&7>(Empty)"
        - inventory adjust slot:hand custom_model_data:1
        - narrate "<&color[#65e645]>Safari Net <&7>» <&a>Released the <context.item.flag[entity].translated_name>"
        - spawn <context.item.flag[entity]> <context.relative> save:spawnedentity
        - if <context.item.has_flag[entityflags]>:
            - spawn <context.item.flag[entity].with[flag_map=<context.item.flag[entityflags]>]> <context.relative>
        - else:
            - spawn <context.item.flag[entity]> <context.relative>