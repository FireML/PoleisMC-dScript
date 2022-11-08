ChatChannelNotify:
    type: world
    events:
        on player joins:
        - wait 5s
        - narrate "<server.flag[ServerName]> <&7>» <&b>You are in <&6><placeholder[settlements_player_info_activechannel]> <&b>Chat"