GlobalChat_Discord:
    type: world
    debug: false
    events:
        on settlements player chats channel:general:
        - define cleanmessage <context.message.translate_cmi_colors.strip_color>
        - define cleanplayername <placeholder[cmi_user_cleannickname]>
        - define cleanprefix <player.chat_prefix.translate_cmi_colors.strip_color>
        - define cleansuffix <player.chat_suffix.translate_cmi_colors.strip_color>
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "<&lb>T<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Penguin]>:
            - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> <discord[Assistant].group[Poleis Server Staff].member[1_penguin].mention>
        - if <[cleanmessage].contains[@Archon]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> <discord[Assistant].group[Poleis Server Staff].role[Archon].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> <discord[Assistant].group[Poleis Server Staff].role[Staff].mention>

        ## When a discord message is sent
        on discord message received for:Assistant:
        - if <context.channel.id> == <proc[CrossChat_Channel]>:
            - define sender <context.new_message.author.nickname[<context.group>].if_null[<context.new_message.author.name>]>
            - define message <context.new_message.text_display>
            - stop if:<context.new_message.author.id.equals[942418085179166721]>
            - announce "<&b><[sender]> <&f>» <[message]>"
            - announce "<[sender]> » <[message]>" to_console