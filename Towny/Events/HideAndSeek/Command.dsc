HnS_Setup_Command:
    type: command
    debug: false
    name: hideandseek
    description: Manage the Hide and Seek Event
    usage: /hideandseek [reset/setlocation/getstick/help]
    permission: poleis.event.hideandseek
    tab completions:
        1: reset|setlocation|getstick|help
    script:
    - choose <context.args.get[1].if_null[help].to_lowercase>:
        - case reset:
            - flag server HideAndSeek.GameID:++
            - narrate "<&e><&l>[HNS] <&f>Game ID updated. All existing seeker sticks invalidated."
        - case setlocation:
            - flag server HideAndSeek.CatchLoc:<player.location>
            - narrate "<&e><&l>[HNS] <&f>Caught players will now be teleported to <player.location.simple.formatted>"
        - case getstick:
            - give HnS_Seeker_Wand
            - narrate "<&e><&l>[HNS] <&f>You have been given a seeker stick"
        - case help:
            - narrate "<&e><&l>*********** Hide and Seek ***********"
            - narrate " <&e>help <&f>- show this help message"
            - narrate " <&e>reset <&f>- updates the hide and seek session and invalidates"
            - narrate "         <&f>any existing seeker sticks"
            - narrate " <&e>setlocation <&f>- set the new location for found players to"
            - narrate "         <&f>be teleported as your current location"
            - narrate " <&e>getstick <&f>- get a seeker stick valid for the current"
            - narrate "         <&f>running round of hide and seek"
        - default:
            - narrate "<&e><&l>*********** Hide and Seek ***********"
            - narrate " <&e>help <&f>- show this help message"
            - narrate " <&e>reset <&f>- updates the hide and seek session and invalidates"
            - narrate "         <&f>any existing seeker sticks"
            - narrate " <&e>setlocation <&f>- set the new location for found players to"
            - narrate "         <&f>be teleported as your current location"
            - narrate " <&e>getstick <&f>- get a seeker stick valid for the current"
            - narrate "         <&f>running round of hide and seek"