FishBait_Command:
    type: command
    debug: false
    name: fishbait
    description: Starts a 10 minute fishing contest
    usage: /fishbait
    permission: poleis.user.fishbait
    tab completions:
      1: <proc[FishBait_TabComplete]>
      2: <player.has_permission[poleis.admin.fishbait].if_true[<server.online_players.parse[name]>].if_false[<list>]>
    script:
    - choose <context.args.first.if_null[null]>:
        - case use:
            - if <player.flag[fishbaits].if_null[0]> <= 0:
                - narrate "<&c>You don't have any Fish Baits"
                - stop
            - if <placeholder[emf_competition_time_left]> != "There is a competition running right now.":
                - execute as_server "emf admin competition start 600"
                - flag <player> fishbaits:--
            - else:
                - narrate "<&c>There is already an EMF Competition active."
                - stop
        - case add:
            - if <player.exists> && <player.has_permission[poleis.admin.fishbait].not>:
                - stop
            - define target <server.match_player[<context.args.get[2]>].if_null[<player>]>
            - flag <[target]> fishbaits:++
            - narrate "<&a>Given <&b><[target].name> <&a>a fish bait. New total is <&b><[target].flag[fishbaits].if_null[0]>" if:<player.equals[<[target]>].not>
            - narrate "<&a>You have been given a fish bait. New total<&co> <&b><[target].flag[fishbaits].if_null[0]>" targets:<[target]>
            - stop
        - case remove:
            - if <player.exists> && <player.has_permission[poleis.admin.fishbait].not>:
                - stop
            - define target <server.match_player[<context.args.get[2]>].if_null[<player>]>
            - flag <[target]> fishbaits:--
            - narrate "<&a>Taken a fish bait from <&b><[target].name> <&a>. New total is <&b><[target].flag[fishbaits].if_null[0]>" if:<player.equals[<[target]>].not>
            - narrate "<&a>You have had a fish bait taken away. New total<&co> <&b><[target].flag[fishbaits].if_null[0]>" targets:<[target]>
            - stop
        - default:
            - narrate "<&a>Your Fish Baits<&co> <&b><player.flag[fishbaits].if_null[0]>"
            - if <player.flag[fishbaits].if_null[0]> > 0:
                - narrate "<&e>Use a fishbait with <&b>/fishbait use"

FishBait_TabComplete:
    type: procedure
    debug: false
    script:
    - define tabcompletes <list>
    - if <player.has_permission[poleis.admin.fishbait]>:
        - define tabcompletes:->:add
        - define tabcompletes:->:remove
    - define tabcompletes:->:use
    - determine <[tabcompletes]>