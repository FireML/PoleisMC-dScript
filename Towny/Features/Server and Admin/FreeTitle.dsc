FreeTitle:
    type: world
    events:
        on player joins:
        - if <server.has_flag[freetitle]> && <player.has_permission[servername.title.free].not>:
            - permission add poleis.title.free
            - narrate "<&6>You have been given the <&b>Free <&6>Title!"

FreeTitleBegin:
    type: command
    name: freetitle
    description: Does Something
    usage: /freetitle
    permission: poleis.admin.freetitle
    script:
    - if <server.has_flag[freetitle].not>:
        - flag server freetitle expire:2w
        - narrate "<&b>Complete. This will stop in 2 weeks."
    - else:
        - narrate "<&c>This has already been started!"