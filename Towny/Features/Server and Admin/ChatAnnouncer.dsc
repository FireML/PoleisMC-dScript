AnnounceToggle:
    type: command
    debug: false
    name: announcement
    description: Does something
    usage: /announcement
    aliases:
    - announcements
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
            - narrate "This is an announcement" targets:<server.online_players.filter[has_flag[NoAnnounce].not]>
            - narrate "This is also an announcement" targets:<server.online_players.filter[has_flag[NoAnnounce].not]>