# A script to power the Staff Team #staffed channel
# Written by FireML

MessageHandler:
    type: world
    debug: false
    events:
        on bungee player joins network:
        - stop if:<server.port.equals[31567].not>
        - if <player.has_permission[poleis.staff].if_null[false]>:
            - ~discordmessage id:Assistant channel:993170619707437137 "<context.name> joined the server."
        on bungee player leaves network:
        - stop if:<server.port.equals[31567].not>
        - if <player.has_permission[poleis.staff].if_null[false]>:
            - ~discordmessage id:Assistant channel:993170619707437137 "<context.name> left the server."