CrossChat:
    type: world
    debug: false
    events:
        on player chats:
        - determine passively cancelled
        - define message <proc[TranslateCMIHex].context[<context.message>].parse_color.escaped>
        - define cleanmessage <proc[TranslateCMIHex].context[<context.message>].strip_color.escaped>
        - define playername <placeholder[cmi_user_nickname].escaped>
        - define cleanplayername <placeholder[cmi_user_cleannickname].escaped>
        - define prefix <player.chat_prefix.parse_color.escaped>
        - define cleanprefix <player.chat_prefix.parse_color.strip_color.escaped>
        - define suffix <player.chat_suffix.parse_color.escaped>
        - define cleansuffix <player.chat_suffix.parse_color.strip_color.escaped>
        - bungee <bungee.list_servers>:
            - announce "<&7><&lb><&b>C<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>"
            - announce "<&lb>C<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>" to_console
        - ~discordmessage id:Assistant channel:1036364849195790357 "<&lb>C<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Admin].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Staff].mention>
        on player joins:
        - determine none
        on player quits:
        - determine none
        after server start:
        - wait 10s
        - ~discordmessage id:Assistant channel:1036364849195790357 "> Creative Server Online"