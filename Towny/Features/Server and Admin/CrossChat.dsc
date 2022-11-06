CrossChat:
    type: world
    debug: false
    events:
        on player chats:
        - determine passively cancelled
        - define message <proc[TranslateCMIHex].context[<context.message>].parse_color>
        - define cleanmessage <proc[TranslateCMIHex].context[<context.message>].strip_color>
        - define playername <placeholder[cmi_user_nickname]>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define prefix <player.chat_prefix.parse_color>
        - define cleanprefix <player.chat_prefix.parse_color.strip_color>
        - bungee <bungee.list_servers>:
            - announce "<&7><&lb><&b>T<&7><&rb> <[prefix]> <&f><[playername]> <&b>➦ <&f><[message]>"
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<[cleanprefix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:ChatBot channel:1036364849195790357 <discord[ChatBot].group[Poleis Staff Team].role[Admin].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:ChatBot channel:1036364849195790357 <discord[ChatBot].group[Poleis Staff Team].role[Staff].mention>
        on player joins:
        - determine none
        on player quits:
        - determine none
        on server start:
        - ~discordconnect id:ChatBot token:<secret[ChatBot_Token]>