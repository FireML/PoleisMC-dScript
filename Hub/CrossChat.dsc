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
            - announce "<&7><&lb><&b>H<&7><&rb> <[prefix]><[suffix]> <&f><[playername]> <&b>➦ <&f><[message]>"
            - announce "<&lb>H<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>" to_console
        - ~discordmessage id:Assistant channel:1036364849195790357 "<&lb>H<&rb> <[cleanprefix]><[cleansuffix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Admin].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:Assistant channel:1036364849195790357 <discord[Assistant].group[Poleis Staff Team].role[Staff].mention>
        on player joins:
        - determine passively none
        - if <player.has_flag[FirstJoined].not>:
            - define playername <player.name>
            - ~discordmessage id:Assistant channel:1036364849195790357 "<[playername]> joined the server for the first time."
            - bungee <bungee.list_servers>:
                - narrate "<&color[#8FCEEB]>Welcome <&6><[playername]> <&color[#8FCEEB]>to <server.flag[ServerName]>" targets:<server.online_players_flagged[!NoJoinMSG].exclude[<player>]>
                - wait 10t
                - if <player.exists> && <player.is_online>:
                    - narrate "<&color[#8FCEEB]>Welcome <&6><[playername]> <&color[#8FCEEB]>to <server.flag[ServerName]>"
            - flag <player> FirstJoined
        on player quits:
        - determine none
        on bungee player joins network flagged:FirstJoined:
        - define playername <context.name>
        - ~discordmessage id:Assistant channel:1036364849195790357 "<[playername]> joined the server."
        - bungee <bungee.list_servers>:
            - narrate "<&7><&lb><&a>+<&7><&rb> <[playername]>" targets:<server.online_players_flagged[!NoLeaveMSG].exclude[<player.if_null[null]>]>
            - wait 10t
            - narrate "<&7><&lb><&a>+<&7><&rb> <[playername]>" if:<player.exists>
        on bungee player leaves network:
        - define playername <context.name>
        - ~discordmessage id:Assistant channel:1036364849195790357 "<[playername]> left the server."
        - bungee <bungee.list_servers>:
            - narrate "<&7><&lb><&c>-<&7><&rb> <[playername]>" targets:<server.online_players_flagged[!NoLeaveMSG].exclude[<player.if_null[null]>]>
        after server start:
        - wait 10s
        - ~discordmessage id:Assistant channel:1036364849195790357 "> Hub Server Online"

BotHandler:
    type: world
    debug: false
    events:
        ## When a discord message is sent
        on discord message received for:Assistant channel:1036364849195790357:
        - define sender <context.new_message.author.nickname[<context.group>].if_null[<context.new_message.author.name>]>
        - define message <context.new_message.text_display>
        - stop if:<context.new_message.author.id.equals[942418085179166721]>
        - bungee <bungee.list_servers>:
            - announce "<&b><[sender]> <&f>» <[message]>"
            - announce "<[sender]> » <[message]>" to_console