DiscordVerifyHandler:
    type: world
    debug: false
    events:
        # Check for any new messages in the verify channel
        on discord message received channel:1031901318501122058 for:VerificationBot:
        # Stop if the message was sent by the bot
        - stop if:<context.new_message.author.id.equals[942418085179166721]>
        # Define the player for easy reference
        - define player <server.match_player[<context.new_message.text_stripped>].if_null[null]>
        # If the player exists
        - if <[player]> != null:
            # Check if the player is already verified
            - if <[player].has_flag[DiscordAccount]>:
                - ~discordmessage id:VerificationBot user:<context.new_message.author.id> "The player you specified is already Verified"
                - stop
            # Apply flags for reference in the command
            - flag <[player]> Verification:<context.new_message.author.id> expire:30s
            - flag <[player]> VerificationUsername:<context.new_message.author.name> expire:30s
            # Tell the player and link to the command
            - narrate "<&d>Verification <&7>» <&6><context.new_message.author.name> <&b>is trying to verify with your username." targets:<[player]>
            - narrate "<&a>Confirm this is you by clicking <&a><element[<&n>here].on_click[/discordverify confirm]>" targets:<[player]>
        # If the player doesn't exist
        - else:
            # Message the discord user
            - ~discordmessage id:VerificationBot user:<context.new_message.author.id> "The player you specified isn't online"
        # Delete the original discord message
        - adjust <context.new_message> delete
        # Connect bot on server start
        on server start:
        - ~discordconnect id:VerificationBot token:<secret[VerificationBot_Token]>

DiscordVerifyCommand:
    type: command
    debug: false
    name: discordverify
    description: Handles Discord Verification
    usage: /discordverify confirm|reset
    tab completions:
      1: confirm|reset
    permission: poleis.user.discordverify
    script:
    # Check if an arg was specified
    - if <context.args.size> == 0:
        - narrate "<&a>Usage<&co> <&e>/discordverify confirm/reset"
        - stop
    # Choose the arg
    - choose <context.args.first>:
        # If arg = confirm
        - case confirm:
            # Check if the player is already verified
            - if <player.has_flag[DiscordAccount]>:
                - narrate "<&d>Verification <&7>» <&c>You are already verified.<&nl><&b>Use <&e>/discordverify reset <&b>to unverify."
                - stop
            # Check if player has a pending verification:
            - if <player.has_flag[Verification].not>:
                - narrate "<&d>Verification <&7>» <&c>You don't have a pending verification request"
                - stop
            # Apply flags for permanent reference
            - flag <player> DiscordAccount:<player.flag[Verification]>
            - flag <player> DiscordAccountName:<player.flag[VerificationUsername]>
            # Give the discord user the member role
            - ~discord id:VerificationBot add_role user:<player.flag[Verification]> role:995477090675724298 group:995362137339858944
            # Message the discord user to let them know
            - ~discordmessage id:VerificationBot user:<player.flag[Verification]> "You are now linked to Minecraft User <player.name>. You have been given the member role."
            # Tell the player that the verification was successful
            - narrate "<&d>Verification <&7>» <&a>Successfully linked your account with <&b><player.flag[VerificationUsername]>"
            # Make a log in the correct discord channel
            - ~discordmessage id:VerificationBot channel:1031901017048109126 "<discord_embed[title=Verification Log;description=Linked Minecraft User <player.name> and Discord User <player.flag[VerificationUsername]>].with[color].as[<&a>]>"
            # Remove Temporary Flags
            - flag <player> Verification:!
            - flag <player> VerificationUsername:!
        # If arg = reset
        - case reset:
            # Check if the player isn't verified
            - if <player.has_flag[DiscordAccount].not>:
                - narrate "<&d>Verification <&7>» <&c>Cannot Unverify. You need to be verified first."
                - stop
            # Remove the discord user's member role
            - ~discord id:VerificationBot remove_role user:<player.flag[DiscordAccount]> role:995477090675724298 group:995362137339858944
            # Message the discord user to let them know
            - ~discordmessage id:VerificationBot user:<player.flag[DiscordAccount]> "You are no longer linked to Minecraft User <player.name>. Your member role has been removed."
            # Tell the player that the unverification was successful
            - narrate "<&d>Verification <&7>» <&a>Successfully unlinked your account from <&b><player.flag[DiscordAccountName]>"
            # Make a log in the correct discord channel
            - ~discordmessage id:VerificationBot channel:1031901017048109126 "<discord_embed[title=Verification Log;Description=Unlinked Minecraft User <player.name> and Discord User <player.flag[DiscordAccountName]>].with[color].as[<&c>]>"
            # Remove Reference Flags
            - flag <player> DiscordAccount:!
            - flag <player> DiscordAccountName:!
        # If arg isn't confirm or reset
        - default:
            # Tell the player how to use the command
            - narrate "<&a>Usage<&co> <&e>/discordverify confirm/reset"