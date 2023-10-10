JobTracker_Handler:
    type: world
    debug: false
    events:
        on jobs player earns exp for job:
        - stop if:<player.has_flag[jobTracker].not>
        - flag <player> expGain:+:<context.experience>

        on jobs player earns money for job:
        - stop if:<player.has_flag[jobTracker].not>
        - flag <player> incomeGain:+:<context.money.round_to[3]>

        on delta time secondly every:6:
        - foreach <server.online_players_flagged[jobTracker]> as:__player:
            - narrate "<&6><player.flag[incomeGain].if_null[0]> <&7>/ <&b><player.flag[expGain].if_null[0]>"
            - flag <player> incomegain:!
            - flag <player> expgain:!

JobTracker_Command:
    type: command
    debug: false
    name: jobtracker
    description: Does something
    usage: /jobtracker
    permission: dscript.mycmd
    script:
    - stop if:<player.exists.not>
    - if <player.has_flag[jobTracker]>:
        - flag <player> jobTracker:!
        - narrate "<&color[#87ceeb]>Disabled Job Tracker"
    - else:
        - flag <player> jobTracker
        - narrate "<&color[#87ceeb]>Enabled Job Tracker"