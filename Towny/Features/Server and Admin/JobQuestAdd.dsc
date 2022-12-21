JobQuestAdd_Command:
    type: command
    debug: false
    name: jobquestadd
    description: Does something
    usage: /jobquestadd [player]
    permission: poleis.admin.jobquestadd
    script:
    - if <context.source_type> != server:
        - narrate "<&c>This command can only be executed from console!"
        - stop
    - define __player <server.match_offline_player[<context.args.first>].if_null[null]>
    - if <player> == null:
        - announce to_console "<&c>Target Player is Invalid"
        - stop
    - flag <player> JobQuestsCompleted:++
    - customevent id:QuestAdd