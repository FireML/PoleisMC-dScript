Marathon_Command:
    type: command
    name: marathon
    description: Allows interaction with the Marathon Event
    usage: /marathon [join/leave/rules]
    permission: poleis.user.marathon
    script:
    - choose <context.args.first.if_null[null]>:
        - case score:
            - narrate "<&b>Marathon Score<&co> <&e><server.flag[marathon.<player>.blocks].if_null[0]> Blocks"
            - stop
        - case top:
            - define toplist <server.flag[marathon].highest[]>
        - case rules:
            - narrate "<&a>Marathon Rules<&co>"
            - narrate "<&f>- <&b>Flying will not count towards your score"
            - narrate "<&f>- <&b>Riding an animal will not count towards your score"
            - narrate "<&f>- <&b>Using boats will not count towards your score"
        - case join:
            - flag <player> marathon
            - flag server marathon.<player>
            - narrate "<&e>Welcome to the Marathon Event!"
            - narrate "<&e>This event has one goal only: <&c>To run the furthest distance"
            - narrate <element[<&a>Click to read the rules].on_click[/marathon rules]>