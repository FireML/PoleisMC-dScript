ToggleChat_Command:
    type: command
    debug: false
    name: togglechat
    description: Toggles Chat
    usage: /togglechat
    script:
    - if <player.has_flag[chatdisabled]>:
        - flag <player> chatdisabled:!
        - narrate "<&7>You have joined Chat Channel <&6>General"
    - else:
        - flag <player> chatdisabled
        - narrate "<&7>You have left Chat Channel General"

MuteChat_Command:
    type: command
    debug: false
    name: mutechat
    description: Completely disables chat until toggled again
    usage: /mutechat
    permission: poleis.staff.mutechat
    script:
    - if <server.has_flag[chatmanager.muted]>:
        - bungee <bungee.list_servers>:
            - flag server chatmanager.muted:!
            - announce "<&nl><proc[servername]> <&color[#87ceeb]>Chat has been unmuted.<&nl>"
    - else:
        - bungee <bungee.list_servers>:
            - flag server chatmanager.muted
            - announce "<&nl><proc[servername]> <&color[#87ceeb]>Chat has been muted.<&nl>"

CrossChat_Handler:
    type: world
    debug: false
    events:
        on player chats:
        - determine passively cancelled
        - if <server.has_flag[chatmanager.muted]> && <player.has_permission[poleis.staff.mutechat.bypass].not>:
            - narrate "<proc[servername]> <&c>Chat is currently muted!"
            - stop
        - if <player.has_flag[chatDisabled]>:
            - narrate "<proc[servername]> <&c>You have chat disabled! Use <element[<&color[#87ceeb]>/togglechat].on_click[/togglechat].on_hover[<&color[#87ceeb]>/togglechat]> <&c>to enable it!"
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
                - narrate "<&7><&lb><&b>C<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>" targets:<server.online_players_flagged[!chatDisabled]>
            - announce "<&lb>C<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>" to_console
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "<&lb>C<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Penguin]>:
            - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> <discord[Assistant].group[Poleis Server Staff].member[1_penguin].mention>
        - if <[cleanmessage].contains[@Archon]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> <discord[Assistant].group[Poleis Server Staff].role[Archon].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> <discord[Assistant].group[Poleis Server Staff].role[Staff].mention>
        on player joins:
        - determine none
        on player quits:
        - determine none
        after server start:
        - wait 10s
        - ~discordmessage id:Assistant channel:<proc[CrossChat_Channel]> "<&gt> Creative Server Online"

        ## When a discord message is sent
        on discord message received for:Assistant:
        - if <context.channel.id> == <proc[CrossChat_Channel]>:
            - define sender <context.new_message.author.nickname[<context.group>].if_null[<context.new_message.author.name>]>
            - define message <context.new_message.text_display>
            - stop if:<context.new_message.author.id.equals[942418085179166721]>
            - announce "<&b><[sender]> <&f>» <[message]>"
            - announce "<[sender]> » <[message]>" to_console

CrossChat_Channel:
    type: procedure
    debug: false
    script:
    - if <server.port> == 31568:
        - determine 1036364849195790357
    - else if <server.port> == 21568:
        - determine 1146308456689713162
    - else:
        - determine 0