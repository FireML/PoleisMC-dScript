PunishPanel_Command:
    type: command
    debug: false
    name: punish
    description: Does something
    usage: /punish [user]
    tab completions:
      1: <server.online_players.parse[name]>
    permission: poleis.staff.punish
    script:
    - define target <server.match_offline_player[<context.args.get[1]>]>
    - if <[target].exists.not>:
        - narrate "<&c>Invalid Player Specified"
        - stop
    - flag <player> punish.target:<[target]>
    - flag <player> punish.allowOpen
    - execute as_player "cp punishment_gui"
    - flag <player> punish.allowOpen:!

PunishPanel_Handler:
    type: world
    debug: false
    events:
        on command:
        - if <context.args.if_null[<list>].contains[Punishment_GUI]> && <player.has_flag[punish.allowOpen].not>:
            - narrate "<&c>You cannot use this command."
            - determine fulfilled
        on player quit flagged:punish:
        - flag <player> punish:!
        on server start:
        - flag <server.players_flagged[punish]> punish:!