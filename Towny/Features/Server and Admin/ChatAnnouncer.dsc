AnnounceToggle:
    type: command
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
    events:
        on player first login:
        - flag <player> Announce
        on delta time minutely every:30:
        - random:
            - announce "This is an announcement" to_flagged:Announce
            - announce "This is also an announcement" to_flagged:Announce