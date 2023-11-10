# Sleep and Wake Commands
# Written by FireML (08/10/2022)

Chemist_Sleep_Command:
    type: command
    debug: false
    name: sleep
    description: Stops phantoms from spawning
    usage: /sleep auto
    aliases:
    - asleep
    tab completions:
      1: auto
    permission: poleis.jobperk.chemist.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Chemist Level 75.
    script:
    - if <context.args.is_empty> || <context.args.get[1]> != auto:
        # Check if the player doesn't have phantoms spawning
        - if <player.statistic[time_since_rest]> < 72000:
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>You don't feel tired"
            - stop
        # If they do, stop it
        - else:
            - statistic time_since_rest set 0
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>You suddenly feel refreshed"
            - stop
    - else:
        - if <player.has_flag[AutoSleep]>:
            - flag <player> AutoSleep:!
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Disabled Auto Sleep"
        - else:
            - flag <player> AutoSleep
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Enabled Auto Sleep"

Chemist_Wake_Command:
    type: command
    debug: false
    name: wake
    description: Makes phantoms spawn
    usage: /wake
    aliases:
    - awake
    permission: poleis.jobperk.chemist.3
    permission message: <&c>Sorry, you can't use this command until you are <&e>Chemist Level 100.
    script:
    # Check if the player doesn't have phantoms spawning
    - if <player.statistic[time_since_rest]> < 72000:
        - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>You don't feel tired"
        - stop
    # If they do, stop it
    - else:
        - statistic time_since_rest set 0
        - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>You suddenly feel refreshed"
        - stop

Chemist_AutoSleep_Handler:
    type: world
    debug: false
    events:
        on delta time minutely every:10:
        - foreach <server.online_players_flagged[AutoSleep]> as:__player:
            - statistic time_since_rest set 0
        on player joins:
        - if <player.has_flag[AutoSleep]>:
            - statistic time_since_rest set 0
            - wait 5s
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Automatic Sleeping is enabled"