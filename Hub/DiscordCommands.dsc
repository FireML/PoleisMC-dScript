DiscordPunishCommands:
    type: world
    debug: false
    events:
        ## Ban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:ban:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - execute as_server "litebans:ban <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently banned for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was banned for <&dq><[reason]><&dq>"

        ## Unban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:unban:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - execute as_server "litebans:unban <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently unbanned for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was unbanned for <&dq><[reason]><&dq>"

        ## Warn Command
        on discord slash command for:Assistant channel:1036364849195790357 name:warn:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - execute as_server "litebans:warn <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently warned for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was warned for <&dq><[reason]><&dq>"

        ## Mute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:mute:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - execute as_server "litebans:mute <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently muted for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was muted for <&dq><[reason]><&dq>"

        ## Unmute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:unmute:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - execute as_server "litebans:unmute <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently unmuted for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was unmuted for <&dq><[reason]><&dq>"

        ## Kick Command
        on discord slash command for:Assistant channel:1036364849195790357 name:kick:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - execute as_server "litebans:kick <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently kicked for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was kicked for <&dq><[reason]><&dq>"

        ## Tempban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:tempban:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - inject DurationHandler
        - execute as_server "litebans:tempban <proc[IsSilent].context[<[silent]>]> <[user].name> <[duration]> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently banned for <[duration]> for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was banned for <[duration]> for <&dq><[reason]><&dq>"

        ## Tempmute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:tempmute:
        - stop if:<server.port.equals[31567].not>
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - define sender <context.interaction.user.nickname[<context.group>].if_null[<context.interaction.user.name>]>
        - inject DurationHandler
        - execute as_server "litebans:tempmute <proc[IsSilent].context[<[silent]>]> <[user].name> <[duration]> <[reason]> --sender=<[sender]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently muted for <[duration]> for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was muted for <[duration]> for <&dq><[reason]><&dq>"

        ## Mutechat Command
        on discord slash command for:Assistant channel:1036364849195790357 name:mutechat:
        - stop if:<server.port.equals[31567].not>
        - bungeeexecute mutechat
        - if <server.has_flag[ChatMuted]>:
            - ~discordinteraction reply interaction:<context.interaction> "Chat has been unmuted"
            - flag server ChatMuted:!
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "Chat has been muted"
            - flag server ChatMuted

        ## Playerlist Command
        on discord slash command for:Assistant channel:1036364849195790357 name:playerlist:
        - stop if:<server.port.equals[31567].not>
        - define players <list>
        - foreach <bungee.list_servers> as:server:
            - ~bungeetag server:<[server]> <server.online_players> save:online
            - define players:|:<entry[online].result>
        - if <[players].size> == 0:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "Playerlist (<[players].size>)<&co><&nl>- No Players Online"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "Playerlist (<[players].size>)<&co><&nl>- <[players].parse[name].separated_by[<&nl>- ]>"

        ## Chat Mute Flag
        on proxy server mutechat command:
        - if <server.has_flag[ChatMuted]>:
            - flag server ChatMuted:!
        - else:
            - flag server ChatMuted

DefineUser:
    type: task
    debug: false
    script:
    - define user <server.match_offline_player[<context.options.get[user]>].if_null[null]>
    - if <[user]> == null:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "No valid user was specified"
        - stop

DurationHandler:
    type: task
    debug: false
    script:
    - define duration <duration[<context.options.get[duration]>]>
    - if <[duration].exists>:
        - if <[duration]> > <duration[7d]>:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "Invalid Duration Specified (Too Long)"
            - stop
    - else:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "Invalid Duration Specified (Incorrect Format)"
        - stop

IsSilent:
    type: procedure
    debug: false
    definitions: silent
    script:
    - if <[silent]>:
        - determine -s
    - else:
        - determine <empty>

RegisterDiscord:
    type: command
    debug: false
    name: registerdiscord
    description: Does something
    usage: /registerdiscord
    permission: poleis.admin.registerdiscord
    script:
    - ~discordcommand id:Assistant create group:993151635327025182 name:mutechat "description:Mutes Chat"
    - narrate "<&a>MuteChat registered"
    - definemap banoptions:
        1:
            type: string
            name: user
            description: The user you wish to ban
            required: true
        2:
            type: string
            name: reason
            description: Why you are banning this player
            required: true
        3:
            type: boolean
            name: silent
            description: Should this ban be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:ban "description:Bans Players" options:<[banoptions]>
    - narrate "<&a>Ban registered"
    - definemap unbanoptions:
        1:
            type: string
            name: user
            description: The user you wish to unban
            required: true
        2:
            type: string
            name: reason
            description: Why you are unbanning this player
            required: true
        3:
            type: boolean
            name: silent
            description: Should this mute be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:unban "description:Unbans Players" options:<[unbanoptions]>
    - narrate "<&a>Unban registered"
    - definemap warnoptions:
        1:
            type: string
            name: user
            description: The user you wish to warn
            required: true
        2:
            type: string
            name: reason
            description: Why you are warning this player
            required: true
        3:
            type: boolean
            name: silent
            description: Should this warn be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:warn "description:Warns Players" options:<[warnoptions]>
    - narrate "<&a>Warn registered"
    - definemap muteoptions:
        1:
            type: string
            name: user
            description: The user you wish to mute
            required: true
        2:
            type: string
            name: reason
            description: Why you are muting this player
            required: true
        3:
            type: boolean
            name: silent
            description: Should this mute be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:mute "description:Mutes Players" options:<[muteoptions]>
    - narrate "<&a>Mute registered"
    - definemap unmuteoptions:
        1:
            type: string
            name: user
            description: The user you wish to unmute
            required: true
        2:
            type: string
            name: reason
            description: Why you are unmuting this player
            required: true
        3:
            type: boolean
            name: silent
            description: Should this mute be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:unmute "description:Unmutes Players" options:<[unmuteoptions]>
    - narrate "<&a>Unmute registered"
    - definemap kickoptions:
        1:
            type: string
            name: user
            description: The user you wish to kick
            required: true
        2:
            type: string
            name: reason
            description: Why you are kicking this player
            required: true
        3:
            type: boolean
            name: silent
            description: Should this mute be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:kick "description:Kicks Players" options:<[kickoptions]>
    - narrate "<&a>Kick registered"
    - definemap tempbanoptions:
        1:
            type: string
            name: user
            description: The user you wish to tempban
            required: true
        2:
            type: string
            name: duration
            description: How long to ban this player for. (5s, 5m, 5d, etc)
            required: true
        3:
            type: string
            name: reason
            description: Why you are banning this player
            required: true
        4:
            type: boolean
            name: silent
            description: Should this ban be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:tempban "description:Temporarily Bans Players" options:<[tempbanoptions]>
    - narrate "<&a>Tempban registered"
    - definemap tempmuteoptions:
        1:
            type: string
            name: user
            description: The user you wish to tempmute
            required: true
        2:
            type: string
            name: duration
            description: How long to mute this player for. (5s, 5m, 5d, etc)
            required: true
        3:
            type: string
            name: reason
            description: Why you are muting this player
            required: true
        4:
            type: boolean
            name: silent
            description: Should this mute be silent?
            required: true
    - ~discordcommand id:Assistant create group:993151635327025182 name:tempmute "description:Temporarily Mutes Players" options:<[tempmuteoptions]>
    - narrate "<&a>Tempmute registered"
    - ~discordcommand id:Assistant create group:993151635327025182 name:playerlist "description:Shows a list of online players"
    - narrate "<&a>Playerlist registered"