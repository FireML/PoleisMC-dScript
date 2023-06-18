GlobalChat-Discord:
    type: world
    debug: false
    events:
        on settlements player chats channel:general:
        - define cleanmessage <context.message.translate_cmi_colors.strip_color>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define cleanprefix <player.chat_prefix.translate_cmi_colors.strip_color>
        - define cleansuffix <player.chat_suffix.translate_cmi_colors.strip_color>
        - ~discordmessage id:Assistant channel:1036364849195790357 "<&lb>T<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Admin].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Staff].mention>