MessageToggle_Command:
    type: command
    name: messagetoggle
    description: Allows you to toggle certain messages
    usage: /messagetoggle
    tab completions:
      1: msg|join|leave
    permission: poleis.user.messagetoggle
    script:
    - choose <context.args.first>:
        - case msg:
            - execute as_player msgtoggle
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
            - execute as_player "cp messagetoggle"