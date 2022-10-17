AnnounceToggle:
    type: command
    debug: false
    name: announcement
    description: Does something
    usage: /announcement
    permission: poleis.user.announce
    script:
    - if <player.has_flag[Announce]>:
        - flag <player> Announce:!
        - narrate "<&b>Disabled Announcements!"
    - else:
        - flag <player> Announce
        - narrate "<&b>Enabled Announcements!"

ChatAnnouncer:
    type: world
    debug: false
    events:
        on player first login:
        - flag <player> Announce
        on delta time minutely every:30:
        - stop if:<server.online_players.is_empty>
        - random:
            - announce "This is an announcement" to_flagged:Announce
            - announce "This is also an announcement" to_flagged:Announce