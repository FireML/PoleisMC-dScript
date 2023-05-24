Messages_Command:
    type: command
    debug: false
    name: messages
    description: Allows you to toggle certain messages
    usage: /messages [pm/join/leave]
    tab completions:
      1: pm|join|leave
    permission: poleis.user.messages
    script:
    - choose <context.args.first.if_null[null]>:
        - case pm:
            - execute as_player "cmi options acceptingpm toggle"
        - case join:
            - if <player.has_flag[NoJoinMSG]>:
                - bungee <bungee.list_servers>:
                    - flag <player> NoJoinMSG:!
                - narrate "<server.flag[ServerName]> <&7>» <&a>Enabled Join Messages"
            - else:
                - bungee <bungee.list_servers>:
                    - flag <player> NoJoinMSG
                - narrate "<server.flag[ServerName]> <&7>» <&c>Disabled Join Messages"
        - case leave:
            - if <player.has_flag[NoLeaveMSG]>:
                - bungee <bungee.list_servers>:
                    - flag <player> NoLeaveMSG:!
                - narrate "<server.flag[ServerName]> <&7>» <&a>Enabled Leave Messages"
            - else:
                - bungee <bungee.list_servers>:
                    - flag <player> NoLeaveMSG
                - narrate "<server.flag[ServerName]> <&7>» <&c>Disabled Leave Messages"
        - default:
            - execute as_player "cp messages"