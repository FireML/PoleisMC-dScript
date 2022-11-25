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
        - define prefix <proc[TranslateCMIHex].context[<player.chat_prefix>].parse_color>
        - define cleanprefix <proc[TranslateCMIHex].context[<player.chat_prefix>].parse_color.strip_color>
        - bungee <bungee.list_servers>:
            - announce "<&7><&lb><&b>H<&7><&rb> <[prefix]> <&f><[playername]> <&b>➦ <&f><[message]>"
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<[cleanprefix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:ChatBot channel:1036364849195790357 <discord[ChatBot].group[Poleis Staff Team].role[Admin].mention>
        - if <[cleanmessage].contains[@Staff]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:ChatBot channel:1036364849195790357 <discord[ChatBot].group[Poleis Staff Team].role[Staff].mention>
        on player joins:
        - determine passively none
        - if <player.has_flag[FirstJoined].not>:
            - ~discordmessage id:ChatBot channel:1036364849195790357 "<player.name> joined the network for the first time"
            - define player <player.name>
            - bungee <bungee.list_servers>:
                - narrate "<&color[#8FCEEB]>Welcome <&6><[player]> <&color[#8FCEEB]>to <server.flag[ServerName]>" targets:<server.online_players_flagged[!NoJoinMSG].exclude[<player>]>
                - wait 10t
                - narrate "<&color[#8FCEEB]>Welcome <&6><[player]> <&color[#8FCEEB]>to <server.flag[ServerName]>" if:<player.exists.and[<player.is_online>]>
            - flag <player> FirstJoined
        on player quits:
        - determine none
        on bungee player joins network flagged:FirstJoined:
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<player.name> joined the network"
        - stop if:<player.has_flag[Vanished]>
        - define player <player.name>
        - bungee <bungee.list_servers>:
            - narrate "<&7><&lb><&a>+<&7><&rb> <[player]>" targets:<server.online_players_flagged[!NoJoinMSG].exclude[<player>]>
            - wait 10t
            - narrate "<&7><&lb><&a>+<&7><&rb> <[player]>" if:<player.exists.and[<player.is_online>]>
        on bungee player leaves network:
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<player.name> left the network"
        - stop if:<player.has_flag[Vanished]>
        - define player <player.name>
        - bungee <bungee.list_servers>:
            - narrate "<&7><&lb><&c>-<&7><&rb> <[player]>" targets:<server.online_players_flagged[!NoLeaveMSG].exclude[<player>]>

BotHandler:
    type: world
    debug: false
    events:
        ## Load the bot on server start
        on server start:
        - ~discordconnect id:ChatBot token:<secret[ChatBot_Token]>

        ## When a discord message is sent
        on discord message received for:ChatBot channel:1036364849195790357:
        - define sender <context.new_message.author.nickname[<context.group>].if_null[<context.new_message.author.name>]>
        - define message <context.new_message.text_display>
        - stop if:<context.new_message.author.id.equals[780731690523164703]>
        - bungee <bungee.list_servers>:
            - announce "<&b><[sender]> <&f>» <[message]>"
            - announce "<[sender]> » <[message]>" to_console

        on discord slash command for:ChatBot channel:1036364849195790357 name:ban:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define reason <context.options.get[reason].if_null[null]>
        - if <[reason]> == null:
            - bungeeexecute "litebans:ban <[player].name>"
        - else:
            - bungeeexecute "litebans:ban <[player].name> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was banned for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:unban:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define reason <context.options.get[reason].if_null[null]>
        - if <[reason]> == null:
            - bungeeexecute "litebans:unban <[player].name>"
        - else:
            - bungeeexecute "litebans:unban <[player].name> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was unbanned for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:warn:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define reason <context.options.get[reason]>
        - bungeeexecute "litebans:warn <[player].name> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was warned for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:mute:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define reason <context.options.get[reason]>
        - bungeeexecute "litebans:mute <[player].name> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was muted for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:unmute:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define reason <context.options.get[reason]>
        - bungeeexecute "litebans:unmute <[player].name> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was unmuted for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:kick:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define reason <context.options.get[reason]>
        - bungeeexecute "litebans:kick <[player].name> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was kicked for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:tempban:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define duration <context.options.get[duration].if_null[null]>
        - if <[duration]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No duration was specified"
            - stop
        - define reason <context.options.get[reason]>
        - bungeeexecute "litebans:tempban <[player].name> <[duration]> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was tempbanned for <[duration]> for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:tempmute:
        - define player <server.match_offline_player[<context.options.get[player]>].if_null[null]>
        - if <[player]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No player was specified"
            - stop
        - define duration <context.options.get[duration].if_null[null]>
        - if <[duration]> == null:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "No duration was specified"
            - stop
        - define reason <context.options.get[reason]>
        - bungeeexecute "litebans:tempmute <[player].name> <[duration]> <[reason]>"
        - ~discordinteraction reply interaction:<context.interaction> "<[player].name> was tempmuted for <[duration]> for <[reason].equals[null].if_true[<&dq>No Reason Specified<&dq>].if_false[<&dq><[reason]><&dq>]>"

        on discord slash command for:ChatBot channel:1036364849195790357 name:mutechat:
        - bungeeexecute mutechat
        - if <server.has_flag[ChatMuted]>:
            - ~discordinteraction reply interaction:<context.interaction> "Chat has been unmuted"
            - flag server ChatMuted:!
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "Chat has been muted"
            - flag server ChatMuted

        ## Chat Mute Flag
        on proxy server mutechat command:
        - if <server.has_flag[ChatMuted]>:
            - flag server ChatMuted:!
        - else:
            - flag server ChatMuted