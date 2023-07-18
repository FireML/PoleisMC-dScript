## Do not add color to these messages - This is meant to look like a Jobs command.

AutoJoinJobs_Command:
    type: command
    debug: false
    name: autojoinjobs
    description: Toggles Automatic Joining of Jobs
    usage: /autojoinjobs
    script:
    - if <player.has_permission[jobs.autojoin.*]>:
        - execute as_server "lp user <player.name> permission set jobs.autojoin.* false server=towny"
        - narrate "<&f>You have disabled Jobs Auto Join"
    - else:
        - execute as_server "lp user <player.name> permission unset jobs.autojoin.* server=towny"
        - narrate "<&f>You have enabled Jobs Auto Join"