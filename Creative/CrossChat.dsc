ToggleChat_Command:
    type: command
    debug: false
    name: togglechat
    description: Toggles Chat
    usage: /togglechat
    script:
    - if <player.flag[chatdisabled].if_null[false]>:
        - flag <player> chatdisabled:false
        - narrate "<&7>You have joined Chat Channel <&6>General"
    - else:
        - flag <player> chatdisabled:true
        - narrate "<&7>You have left Chat Channel General"

CrossChat_Handler:
    type: world
    debug: false
    events:
        on player chats:
        - determine passively cancelled
        - if <player.flag[chatDisabled].if_null[false]>:
            - stop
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
        - bungee <bungee.list_servers>:
            - if <bungee.server> == towny:
                - narrate "<&7><&lb><&b>C<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>" targets:<server.online_players.filter[resident.chat_channels.contains[general]]>
            - else:
                - narrate "<&7><&lb><&b>C<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>" targets:<server.online_players.filter[flag[chatDisabled].if_null[false].equals[false]]>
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

        ## When a discord message is sent
        on discord message received for:Assistant channel:1036364849195790357:
        - define sender <context.new_message.author.nickname[<context.group>].if_null[<context.new_message.author.name>]>
        - define message <context.new_message.text_display>
        - stop if:<context.new_message.author.id.equals[942418085179166721]>
        - announce "<&b><[sender]> <&f>» <[message]>"
        - announce "<[sender]> » <[message]>" to_console