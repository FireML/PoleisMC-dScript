JobQuestAdd_Command:
    type: command
    name: jobquestadd
    description: Does something
    usage: /jobquestadd [player]
    permission: poleis.admin.jobquestadd
    script:
    - if <context.source_type> != server:
        - narrate "<&c>This command can only be executed with console!"
        - stop
    - define target <server.match_offline_player[<context.args.first>].if_null[null]>
    - if <[target]> == null:
        - announce to_console "<&c>Target Player is Invalid"
        - stop
    - flag <[target]> JobQuestsCompleted:++