DiscordPunishCommands:
    type: world
    debug: false
    events:
        ## Ban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:ban:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - bungeeexecute "litebans:ban <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently banned for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was banned for <&dq><[reason]><&dq>"

        ## Unban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:unban:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - bungeeexecute "litebans:unban <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently unbanned for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was unbanned for <&dq><[reason]><&dq>"

        ## Warn Command
        on discord slash command for:Assistant channel:1036364849195790357 name:warn:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - bungeeexecute "litebans:warn <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently warned for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was warned for <&dq><[reason]><&dq>"

        ## Mute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:mute:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - bungeeexecute "litebans:mute <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently muted for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was muted for <&dq><[reason]><&dq>"

        ## Unmute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:unmute:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - bungeeexecute "litebans:unmute <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently unmuted for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was unmuted for <&dq><[reason]><&dq>"

        ## Kick Command
        on discord slash command for:Assistant channel:1036364849195790357 name:kick:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - bungeeexecute "litebans:kick <proc[IsSilent].context[<[silent]>]> <[user].name> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently kicked for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was kicked for <&dq><[reason]><&dq>"

        ## Tempban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:tempban:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - inject DurationHandler
        - bungeeexecute "litebans:tempban <proc[IsSilent].context[<[silent]>]> <[user].name> <[duration]> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently banned for <[duration]> for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was banned for <[duration]> for <&dq><[reason]><&dq>"

        ## Tempmute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:tempmute:
        - inject DefineUser
        - define reason <context.options.get[reason]>
        - define silent <context.options.get[silent]>
        - inject DurationHandler
        - bungeeexecute "litebans:tempmute <proc[IsSilent].context[<[silent]>]> <[user].name> <[duration]> <[reason]>"
        - if <[silent]>:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was silently muted for <[duration]> for <&dq><[reason]><&dq>"
        - else:
            - ~discordinteraction reply interaction:<context.interaction> "<[user].name> was muted for <[duration]> for <&dq><[reason]><&dq>"

        ## Mutechat Command
        on discord slash command for:Assistant channel:1036364849195790357 name:mutechat:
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
    - define duration <context.options.get[duration]>
    - if <[duration].ends_with[m]> || <[duration].ends_with[s]> || <[duration].ends_with[h]> || <[duration].ends_with[d]>:
        - if <[duration].ends_with[d]> && <[duration].before[d]> > 7:
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "Duration is too long! 7d Maximum."
            - stop
    - else:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "Duration must end with a time identifier. (s/m/h/d)"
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

RegisterPunish:
    type: command
    debug: false
    name: registerpunish
    description: Does something
    usage: /registerpunish
    permission: poleis.admin.registerpunish
    script:
    - ~discordcommand id:Assistant create group:993151635327025182 name:mutechat "description:Mutes Chat"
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