DiscordReminders:
    type: world
    events:
        on discord slash command for:Assistant name:reminder:
        - define user <context.interaction.user>
        - define message <context.options.get[reminder]>
        - define duration <duration[<context.options.get[duration]>]>
        - if <[duration].add[10s].if_null[null]> != null && <[duration].add[10s].formatted.starts_with[negative].not>:
            - discordinteraction reply interaction:<context.interaction> ephemeral "Your reminder has been set"
            - wait <[duration]>
            - discordmessage id:Assistant channel:<context.channel> "<[user].mention>, Your reminder<&co> <[message]>"
        - else:
            - discordinteraction reply interaction:<context.interaction> ephemeral "Invalid Duration. Please try again"