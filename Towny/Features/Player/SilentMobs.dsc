SilentMobsHandler:
    type: world
    events:
        on player right clicks entity:
        - ratelimit <player> 3t
        - stop if:<context.item.exists.not>
        - if <context.item.material.name> == name_tag && <context.item.display.to_lowercase> == silent:
            - adjust <context.entity> silent:true
        - else if <context.item.material.name> == name_tag && <context.item.display.to_lowercase> != silent:
            - adjust <context.entity> silent:false
        - else:
            - stop