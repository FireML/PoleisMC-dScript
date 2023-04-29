MapartBlacklist_World:
    type: world
    debug: false
    events:
        after player changes world to Mapart permission:group.mapartblacklist:
        - stop if:<player.is_op>
        - execute as_server "back <player.name>"