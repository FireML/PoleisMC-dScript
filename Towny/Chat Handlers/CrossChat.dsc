CrossChat:
    type: world
    debug: false
    events:
        on settlements player chats:
        - if <server.has_flag[chatmanager.muted]> && <player.has_permission[poleis.staff.mutechat.bypass].not>:
            - narrate "<proc[servername]> <&c>Chat is currently muted!"
            - determine cancelled
        - stop if:<context.channel.equals[general].not>
        - if <player.in_group[ccem]> || <player.in_group[helper]>:
            - define message <context.message.translate_cmi_colors>
        - else:
            - define message <context.message.translate_cmi_colors.strip_color>
        - define cleanmessage <context.message.translate_cmi_colors.strip_color>
        - define playername <placeholder[cmi_user_nickname]>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define prefix <player.chat_prefix.translate_cmi_colors>
        - define cleanprefix <player.chat_prefix.translate_cmi_colors.strip_color>
        - define suffix <player.chat_suffix.translate_cmi_colors>
        - define cleansuffix <player.chat_suffix.translate_cmi_colors.strip_color>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - narrate "<&7><&lb><&b>T<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>" targets:<server.online_players_flagged[!chatDisabled]>
            - announce "<&lb>T<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>" to_console
        on player joins:
        - determine none
        on player quits:
        - determine none
        after server start:
        - wait 10s
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "<&gt> Towny Server Online"

CrossChat_Channel:
    type: procedure
    debug: false
    script:
    - if <server.port> == 31566:
        - determine 1036364849195790357
    - else if <server.port> == 21566:
        - determine 1146308456689713162
    - else:
        - determine 0