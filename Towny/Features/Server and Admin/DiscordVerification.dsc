DiscordVerifyHandler:
    type: world
    debug: false
    events:
        # Check for any new messages in the verify channel
        on discord message received channel:1031901318501122058 for:Assistant:
        # Stop if the server isn't live
        - stop if:<server.port.equals[31566].not>
        # Stop if the message was sent by the bot
        - stop if:<context.new_message.author.id.equals[<discord[Assistant].self_user.id>]>
        # Define the player for easy reference
        - define player <server.match_offline_player[<context.new_message.text_stripped>].if_null[null]>
        # Delete the original discord message
        - adjust <context.new_message> delete
        # If the player exists
        - if <[player]> != null:
            # Check if the player is already verified
            - if <[player].has_flag[DiscordAccount]>:
                - ~discordinteraction reply interaction:<context.interaction> ephemeral "This minecraft user is already verified."
                - stop
            # Apply flags for reference in the command
            - flag <[player]> Verification:<context.new_message.author> expire:30s
            - flag <[player]> VerificationUsername:<context.new_message.author.name> expire:30s
            # Tell the player and link to the command
            - narrate "<proc[ServerName]> <&6><context.new_message.author.name> <&color[#87CEEB]>is trying to verify with your username." targets:<[player]>
            - narrate "<&a><element[Confirm this is you by clicking <&n>here].on_click[/discordverify confirm]>" targets:<[player]>
        # If the player doesn't exist
        - else:
            # Message the discord user
            - ~discordmessage id:Assistant user:<context.new_message.author.id> "The player you specified isn't online"
        on discord slash command for:Assistant channel:1031901318501122058 name:verify:
        # Stop if the server isn't live
        - stop if:<server.port.equals[31566].not>
        # Define the player for easy reference
        - define player <server.match_offline_player[<context.options.get[username]>].if_null[null]>
        # If the player exists
        - if <[player]> != null:
            # Check if the player is already verified
            - if <[player].has_flag[DiscordAccount]>:
                - ~discordinteraction reply interaction:<context.interaction> ephemeral "This minecraft user is already verified."
                - stop
            # Apply flags for reference in the command
            - flag <[player]> Verification:<context.interaction.user> expire:30s
            - flag <[player]> VerificationUsername:<context.interaction.user.name> expire:30s
            # Tell the player and link to the command
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "Request has been sent to your Minecraft User."
            - narrate "<proc[ServerName]> <&6><context.interaction.user.name> <&color[#87CEEB]>is trying to verify with your username." targets:<[player]>
            - narrate "<&a><element[Confirm this is you by clicking <&n>here].on_click[/discordverify confirm]>" targets:<[player]>
        # If the player doesn't exist
        - else:
            # Message the discord user
            - ~discordinteraction reply interaction:<context.interaction> ephemeral "The player you specified isn't online"
        # Reverify a player if they rejoin the discord server
        on discord user joins group:995362137339858944 for:Assistant:
        # Stop if the server isn't live
        - stop if:<server.port.equals[31566].not>
        - define user <context.user>
        - define username <context.user.name>
        - if <server.flag[VerifiedDiscordAccounts].if_null[<list>].contains[<[user]>]>:
            - ~discord id:Assistant add_role user:<[user]> role:995477090675724298 group:995362137339858944
            - ~discordmessage id:Assistant channel:1031901017048109126 "<discord_embed[title=Verification Log;description=Reverified Discord User <[username]> as they are linked to a Minecraft User].with[color].as[<&a>]>"

DiscordVerifyCommand:
    type: command
    debug: false
    name: discordverify
    description: Handles Discord Verification
    usage: /discordverify [confirm/reset]
    tab completions:
      1: confirm|reset|updatename|<player.is_op.if_true[resend].if_false[<empty>]>
    permission: poleis.user.discordverify
    script:
    # Stop if the server isn't live
    - if <server.port> != 31566:
        - narrate "<&c>This command is disabled on this server."
        - stop
    # Check if an arg was specified
    - if <context.args.size> == 0:
        - narrate "/discordverify confirm/reset/updatename" format:usage_format
        - stop
    # Choose the arg
    - choose <context.args.first>:
        # If arg = confirm
        - case confirm:
            # Check if the player is already verified
            - if <player.has_flag[DiscordAccount]>:
                - narrate "<proc[ServerName]> <&c>You are already verified.<&nl><&color[#87CEEB]>Use <&e>/discordverify reset <&color[#87CEEB]>to unverify."
                - stop
            # Check if player has a pending verification:
            - if <player.has_flag[Verification].not>:
                - narrate "<proc[ServerName]> <&c>You don't have a pending verification request"
                - stop
            # Apply flags for permanent reference
            - flag <player> DiscordAccount:<player.flag[Verification]>
            - flag <player> DiscordAccountName:<player.flag[VerificationUsername]>
            - flag server VerifiedDiscordAccounts:->:<player.flag[Verification]> if:<server.flag[VerifiedDiscordAccounts].contains[<player.flag[Verification]>].not>
            # Give the discord user the member role
            - ~discord id:Assistant add_role user:<player.flag[Verification]> role:995477090675724298 group:995362137339858944
            # Set the discord user's name to the member's name
            - ~discord id:Assistant rename "<player.name>" user:<player.flag[Verification]> group:995362137339858944
            # Tell the player that the verification was successful
            - narrate "<proc[ServerName]> <&color[#87CEEB]>Successfully linked your account with <&b><player.flag[VerificationUsername]>"
            # Make a log in the correct discord channel
            - ~discordmessage id:Assistant channel:1031901017048109126 "<discord_embed[title=Verification Log;description=Linked Minecraft User <player.name> and Discord User <player.flag[VerificationUsername]>].with[color].as[<&a>]>"
            # Remove Temporary Flags
            - flag <player> Verification:!
            - flag <player> VerificationUsername:!
        # If arg = updatename
        - case updatename:
            # Check if the player is already verified
            - if <player.has_flag[DiscordAccount].not>:
                - narrate "<proc[ServerName]> <&c>You are not verified."
                - stop
            - ~discord id:Assistant rename "<player.name>" user:<player.flag[DiscordAccount]> group:995362137339858944
            - narrate "<proc[ServerName]> <&color[#87ceeb]>Successfully updated your discord username."
        # If arg = reset
        - case reset:
            # Check if the player isn't verified
            - if <player.has_flag[DiscordAccount].not>:
                - narrate "<proc[ServerName]> <&c>Cannot Unverify. You need to be verified first."
                - stop
            - define account <player.flag[DiscordAccountName]>
            - define discriminator <player.flag[DiscordAccount].discriminator>
            - define member <[account]><&ns><[discriminator]>
            # Remove the discord user's member role
            - ~discord id:Assistant remove_role user:<player.flag[DiscordAccount]> role:995477090675724298 group:995362137339858944 if:<server.flag[MainDiscord].member[<[member]>].exists>
            # Tell the player that the unverification was successful
            - narrate "<proc[ServerName]> <&color[#87CEEB]>Successfully unlinked your account from <&b><player.flag[DiscordAccountName]>"
            # Make a log in the correct discord channel
            - ~discordmessage id:Assistant channel:1031901017048109126 "<discord_embed[title=Verification Log;Description=Unlinked Minecraft User <player.name> and Discord User <player.flag[DiscordAccountName]>].with[color].as[<&c>]>"
            # Remove Reference Flags
            - flag server VerifiedDiscordAccounts:<-:<player.flag[DiscordAccountName]> if:<server.flag[VerifiedDiscordAccounts].contains[<player.flag[DiscordAccountName]>]>
            - flag <player> DiscordAccount:!
            - flag <player> DiscordAccountName:!
        - case resend:
            - stop if:<player.is_op.not>
            - ~discordmessage id:Assistant channel:1031901318501122058 <discord_embed[title=How to Verify;description=To verify your account, please type your minecraft username in this channel.<n>If this does not work, you can also use `/verify` in this channel.<n><n>You must then enter the towny server and type `/discordverify confirm` in-game.<n><n>To unverify, type `/discordverify reset` on the towny server.]>
        # If arg isn't confirm or reset
        - default:
            # Tell the player how to use the command
            - narrate "/discordverify confirm/reset/updatename" format:usage_format