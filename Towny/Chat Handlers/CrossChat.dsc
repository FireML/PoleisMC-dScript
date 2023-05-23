CrossChat:
    type: world
    debug: false
    events:
        on settlements player chats channel:general:
        - define message <proc[TranslateCMIHex].context[<context.message>].parse_color>
        - define cleanmessage <proc[TranslateCMIHex].context[<context.message>].strip_color>
        - define playername <placeholder[cmi_user_nickname]>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define prefix <player.chat_prefix.parse_color>
        - define cleanprefix <player.chat_prefix.parse_color.strip_color>
        - define suffix <player.chat_suffix.parse_color>
        - define cleansuffix <player.chat_suffix.parse_color.strip_color>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - announce "<&7><&lb><&b>T<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>"
            - announce "<&lb>T<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>" to_console
        on player chats:
        - stop if:<server.plugins.parse[name].contains[Settlements]>
        - define message <proc[TranslateCMIHex].context[<context.message>].parse_color>
        - define cleanmessage <proc[TranslateCMIHex].context[<context.message>].strip_color>
        - define playername <placeholder[cmi_user_nickname]>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define prefix <player.chat_prefix.parse_color>
        - define cleanprefix <player.chat_prefix.parse_color.strip_color>
        - define suffix <player.chat_suffix.parse_color>
        - define cleansuffix <player.chat_suffix.parse_color.strip_color>
        - bungee <bungee.list_servers.exclude[<bungee.server>]>:
            - announce "<&7><&lb><&b>T<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>"
            - announce "<&lb>T<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>" to_console
        on player joins:
        - determine none
        on player quits:
        - determine none
        after server start:
        - wait 10s
        - ~discordmessage id:Assistant channel:1036364849195790357 "> Towny Server Online"