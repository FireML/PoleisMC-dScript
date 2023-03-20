AnnounceToggle:
    type: command
    debug: false
    name: announcement
    description: Toggles Announcements
    usage: /announcement
    aliases:
    - announcements
    - announce
    permission: poleis.user.announce
    script:
    - if <player.has_flag[NoAnnounce]>:
        - flag <player> NoAnnounce:!
        - narrate "<&b>Enabled Announcements!"
    - else:
        - flag <player> NoAnnounce
        - narrate "<&b>Disabled Announcements!"

ChatAnnouncer:
    type: world
    debug: false
    events:
        on delta time minutely every:30:
        - stop if:<server.online_players.is_empty>
        - random:
            - repeat 1:
                - narrate "<&nbsp.repeat[20]><&color[#87CEEB]>Join our Discord Server!" targets:<server.online_players_flagged[!NoAnnounce]>
                - narrate <&nbsp.repeat[16]><&e>https://discord.gg/eCTUsrgJnG targets:<server.online_players_flagged[!NoAnnounce]>