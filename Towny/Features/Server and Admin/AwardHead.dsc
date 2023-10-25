AwardHead_Command:
    type: command
    debug: false
    name: awardhead
    description: Awards a player with their own head
    usage: /awardhead [player]
    tab completions:
      1: <server.online_players.parse[name]>
    permission: poleis.admin.awardhead
    script:
    - define target <server.match_offline_player[<context.args.get[1].if_null[]>]>
    - stop if:<[target].exists.not>
    - give to:<[target].inventory> <item[player_head].with[skull_skin=<[target].uuid>]>
    - narrate "<proc[servername]> <&color[#87ceeb]>You have been awarded your own head!" targets:<[target]>