GlobalChat-Discord:
    type: world
    debug: false
    events:
        on settlements player chats channel:general:
        - define cleanmessage <proc[TranslateCMIHex].context[<context.message>].strip_color>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define cleanprefix <player.chat_prefix.parse_color.strip_color>
        - define cleansuffix <player.chat_suffix.parse_color.strip_color>
        - ~discordmessage id:Assistant channel:1036364849195790357 "<&lb>T<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Admin].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Staff].mention>
        after server start:
        - wait 10s
        - ~discordmessage id:Assistant channel:1036364849195790357 "> Towny Server Online"