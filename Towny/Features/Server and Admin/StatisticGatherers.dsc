## All commands inside this file should only be executed by Console.

## Statistic Gatherers
## Written by FireML (23/02/2023)

FishAdd_Command:
    type: command
    debug: false
    name: fishadd
    description: Counts EMF Fish Caught
    usage: /fishadd [player]
    permission: poleis.console.fishadd
    script:
    - if <context.source_type> != server:
        - narrate "<&c>This command can only be executed from console!"
        - stop
    - define __player <server.match_offline_player[<context.args.first>].if_null[null]>
    - if <player> == null:
        - announce to_console "<&c>Target Player is Invalid"
        - stop
    - flag <player> FishCaught:++

JobQuestAdd_Command:
    type: command
    debug: false
    name: jobquestadd
    description: Counts Completed Job Quests
    usage: /jobquestadd [player]
    permission: poleis.console.jobquestadd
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