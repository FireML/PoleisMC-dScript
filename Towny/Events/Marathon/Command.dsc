Marathon_Command:
    type: command
    name: marathon
    description: Allows interaction with the Marathon Event
    usage: /marathon [join/leave/score/top]
    permission: poleis.user.marathon
    script:
    - choose <context.args.first.if_null[null]>:
        - case start:
            - if <server.has_flag[marathon]>:
                - narrate "<&c>There is already a Marathon Event Active"
                - stop
            - flag server marathon expire:24h
            - narrate <empty> targets:<server.online_players>
            - narrate "<&e>A Marathon Event has begun!" targets:<server.online_players>
            - narrate "<&e>To join, type <&b>/marathon join" targets:<server.online_players>
            - narrate <empty> targets:<server.online_players>
            - wait 24h
            - inject Marathon_Complete
        - case score:
            - narrate "<&b>Marathon Score<&co> <&e><player.flag[marathon.blocks].if_null[0]> Blocks"
            - stop
        - case top:
            - if <server.has_flag[marathon].not>:
                - narrate "<&c>There is currently no active marathon event"
                - stop
            - if <server.flag[marathon].is_empty>:
                - narrate "<&b><&m>-----<&6> Top Marathon Scores <&b><&m>-----"
                - narrate <empty>
                - narrate "<&c>No scores at this time"
                - narrate <empty>
                - narrate "<&b><&m>-----<&6> Top Marathon Scores <&b><&m>-----"
                - stop
            - define toplist <server.flag[marathon].highest[flag[marathon.blocks]].count[10]>
            - narrate "<&b><&m>-----<&6> Top Marathon Scores <&b><&m>-----"
            - narrate <empty>
            - repeat 10:
                - repeat stop if:<[toplist].get[<[value]>].name.exists.not>
                - narrate "<&b><[value]>. <&6><[toplist].get[<[value]>].name.if_null[<empty>]><&co> <&e><[toplist].get[<[value]>].flag[marathon.blocks].if_null[<empty>]> Blocks"
            - narrate <empty>
            - narrate "<&b><&m>-----<&6> Top Marathon Scores <&b><&m>-----"
        - case join:
            - if <player.has_flag[marathon]>:
                - narrate "<&a>You already joined the Marathon Event"
                - stop
            - flag <player> marathon
            - flag server marathon:->:<player>
            - narrate <empty>
            - narrate "<&e>Welcome to the Marathon Event!"
            - narrate "<&e>This event has one goal only: <&c>To run the furthest distance"
            - narrate "<&f>Note<&co> <&b>Flying, Riding Animals, and Using Boats will not count towards your score"
            - narrate <empty>

Marathon_Complete:
    type: task
    script:
    - narrate "Hello, world!"