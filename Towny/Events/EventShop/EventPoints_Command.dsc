EventPoints_Command:
    type: command
    name: eventpoints
    description: Handles Event Points
    usage: /eventpoints add/remove/set [amount] [target]
    permission: poleis.admin.eventpoints
    tab completions:
      1: add|remove|set
      2: [amount]
      3: <server.online_players>
    script:
    - define action <context.args.get[1].if_null[null]>
    - define amount <context.args.get[2].if_null[null]>
    - define target <server.match_offline_player[<context.args.get[3]>].if_null[null]>
    - if <[action]> == null:
        - narrate "<&c>Invalid Action Specified (add/remove/set)"
        - stop
    - if <[amount]> == null || <[amount].is_integer.not> || <[amount]> < 1:
        - narrate "<&c>Invalid Amount Specified"
        - stop
    - if <[target]> == null:
        - narrate "<&c>Invalid Target Specified"
        - stop
    - choose <[action]>:
        - case add:
            - flag <[target]> EventPoints:+:<[amount]>
            - narrate "<&a>Given <[amount]> Event Points to <[target].name>"
        - case remove:
            - if <[target].flag[EventPoints].if_null[0].sub[<[amount]>]> < 0:
                - narrate "<&c>Target's Event Tokens would be less than 0"
                - stop
            - flag <[target]> EventPoints:-:<[amount]>
            - narrate "<&a>Taken <[amount]> Event Points from <[target].name>"
        - case set:
            - flag <[target]> EventPoints:<[amount]>
            - narrate "<&a>Set <[target].name>'s Event Tokens to <[amount]>"
        - default:
            - narrate "<&c>Usage<&co> <&e>/eventpoints add/remove/set [amount] [target]"