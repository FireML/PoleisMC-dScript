DiscordPunishCommands:
    type: world
    events:
        ## Ban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:ban:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Unban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:unban:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Warn Command
        on discord slash command for:Assistant channel:1036364849195790357 name:warn:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Mute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:mute:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Unmute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:unmute:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Kick Command
        on discord slash command for:Assistant channel:1036364849195790357 name:kick:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Tempban Command
        on discord slash command for:Assistant channel:1036364849195790357 name:tempban:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
        ## Tempmute Command
        on discord slash command for:Assistant channel:1036364849195790357 name:tempmute:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "This is still a Work in Progress"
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
    script:
    - define user <server.match_offline_player[<context.options.get[user]>].if_null[null]>
    - if <[user]> == null:
        - ~discordinteraction reply interaction:<context.interaction> ephemeral "No valid user was specified"
        - stop

DefineSilence:
    type: procedure
    definitions: silent
    script:
    - if <[silent]> != true:
        - determine <empty>
    - else:
        - determine -s


RegisterPunish:
    type: command
    name: rpunish
    description: Does something
    usage: /rpunish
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