TradeChat-Discord:
    type: world
    debug: false
    events:
        on settlements player chats channel:trade:
        - define cleanmessage <context.message.translate_cmi_colors.strip_color>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - ~discordmessage id:Assistant channel:1091666920316608582 "<&lb>Trade<&rb> <[cleanplayername]> ➦ <[cleanmessage]>"