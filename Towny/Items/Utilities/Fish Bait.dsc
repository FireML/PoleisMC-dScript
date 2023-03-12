FishBait_Item:
    type: item
    debug: false
    material: rabbit_stew
    display name: <&b>Fish Bait <&7>(Right Click)
    lore:
    - <empty>
    - <&color[#0cfafa]>Starts a 10 minute fishing contest
    flags:
        PreventConsume: true

FishBait_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:FishBait_Item:
        - if <placeholder[emf_competition_time_left]> != "There is a competition running right now.":
            - execute as_server "emf admin competition start 600"
            - take <context.item>
        - else:
            - narrate "<&c>There is already an EMF Competition active."