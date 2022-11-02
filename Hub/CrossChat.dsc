CrossChat:
    type: world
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
            - announce "<&7><&lb><&b>H<&7><&rb> <[prefix]> <&f><[playername]> <&b>➦ <&f><[message]>"
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<[cleanprefix]> <[cleanplayername]> ➦ <[cleanmessage]>"
        - if <[cleanmessage].contains[@Admin]> && <player.has_permission[poleis.staff]>:
            - ~discordmessage id:ChatBot channel:1036364849195790357 <discord[ChatBot].group[Poleis Staff Team].role[Admin].mention>
        on player joins:
        - determine none
        on player quits:
        - determine none
        after bungee player joins network flagged:!FirstJoinMSG:
        - wait 2s
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<player.name> joined the network for the first time"
        - bungee <bungee.list_servers>:
            - wait 10t
            - announce "<&color[#8FCEEB]>Welcome <&6><player.name> <&color[#8FCEEB]>to <server.flag[ServerName]>"
        - flag <player> FirstJoinMSG
        after bungee player joins network flagged:FirstJoinMSG:
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<player.name> joined the network"
        - bungee <bungee.list_servers>:
            - wait 10t
            - announce "<&7><&lb><&a>+<&7><&rb> <player.name>"
        on bungee player leaves network:
        - ~discordmessage id:ChatBot channel:1036364849195790357 "<player.name> left the network"
        - bungee <bungee.list_servers>:
            - wait 10t
            - announce "<&7><&lb><&c>-<&7><&rb> <player.name>"

BotHandler:
    type: world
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
        - if <[duration]> == null || <[duration].contains[s|m|h|d|w|mo|y].not>:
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
        - if <[duration]> == null || <[duration].contains[s|m|h|d|w|mo|y].not>:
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

BanAddCommand:
    type: command
    name: mycmd
    description: Does something
    usage: /mycmd <&lt>arg<&gt>
    permission: dscript.mycmd
    script:
    - definemap options:
        1:
          type: string
          name: player
          description: The player you wish to tempban
          required: true
        2:
          type: string
          name: duration
          description: How long to ban this player for
          required: true
        3:
          type: string
          name: reason
          description: The reason you are banning this player
          required: false
    - ~discordcommand id:ChatBot create group:993151635327025182 name:tempban "description:Tempbans players" options:<[options]>
    - definemap options2:
        1:
          type: string
          name: player
          description: The player you wish to tempmute
          required: true
        2:
          type: string
          name: duration
          description: How long to mute this player for
          required: true
        3:
          type: string
          name: reason
          description: The reason you are muting this player
          required: false
    - ~discordcommand id:ChatBot create group:993151635327025182 name:tempmute "description:Tempmutes players" options:<[options2]>