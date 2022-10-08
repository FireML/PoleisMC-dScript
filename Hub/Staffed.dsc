# A script to power the Staff Team #staffed channel
# Written by FireML

MessageHandler:
    type: world
    debug: false
    events:
        on server start:
        - ~discordconnect id:Staffed token:<secret[Staffed_Token]>
        on bungee player joins network:
        - if <player.has_permission[poleis.staff].if_null[false]>:
            - ~discordmessage id:Staffed channel:993170619707437137 "<player.name> joined the server."
            - flag server StaffOnline:+:1
        on bungee player leaves network:
        - if <player.has_permission[poleis.staff].if_null[false]>:
            - ~discordmessage id:Staffed channel:993170619707437137 "<player.name> left the server."
            - flag server StaffOnline:-:1
            - wait 5s
            - if <server.flag[StaffOnline].if_null[0]> == 0:
                - ~discordmessage id:Staffed channel:993170619707437137 "No staff members online!"