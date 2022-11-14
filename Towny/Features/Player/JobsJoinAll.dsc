JobsAutoJoinAll:
    type: world
    debug: false
    events:
        after player joins:
        - wait 5s
        - if <player.has_flag[AutoJoined].not>:
            - flag player AutoJoined
            - inject JobsJoinAll_Task
        - if <player.has_flag[AutoJobJoin]>:
            - inject JobsJoinAll_Task
            - narrate "<server.flag[ServerName]> <&7>» <&b>Jobs Auto Join is enabled."

JobsJoinAll_Command:
    type: command
    debug: false
    name: jja
    description: Joins all jobs
    usage: /jja
    tab completions:
      1: auto
    permission: jobs.command.joinall
    script:
    - if <context.args.get[1].if_null[null]> == auto:
        - if <player.has_flag[AutoJobJoin]>:
            - flag <player> AutoJobJoin:!
            - narrate "<&f>You have disabled Jobs Auto Join"
        - else:
            - flag <player> AutoJobJoin
            - inject JobsJoinAll_Task
            - narrate "<&f>You have enabled Jobs Auto Join"
    - else:
        - if <player.current_jobs.size> == <jobs.size>:
            - narrate "<&f>You are already in all jobs"
            - stop
        - inject JobsJoinAll_Task
        - narrate "<&f>You have joined all jobs"

JobsJoinAll_Task:
    type: task
    debug: false
    script:
    - wait 1t
    - jobs join adventurer player:<player> if:<player.current_jobs.parse[name].contains[adventurer].not>
    - wait 1t
    - jobs join aquanaut player:<player> if:<player.current_jobs.parse[name].contains[aquanaut].not>
    - wait 1t
    - jobs join blacksmith player:<player> if:<player.current_jobs.parse[name].contains[blacksmith].not>
    - wait 1t
    - jobs join builder player:<player> if:<player.current_jobs.parse[name].contains[builder].not>
    - wait 1t
    - jobs join chef player:<player> if:<player.current_jobs.parse[name].contains[chef].not>
    - wait 1t
    - jobs join digger player:<player> if:<player.current_jobs.parse[name].contains[digger].not>
    - wait 1t
    - jobs join farmer player:<player> if:<player.current_jobs.parse[name].contains[farmer].not>
    - wait 1t
    - jobs join hellwalker player:<player> if:<player.current_jobs.parse[name].contains[hellwalker].not>
    - wait 1t
    - jobs join miner player:<player> if:<player.current_jobs.parse[name].contains[miner].not>
    - wait 1t
    - jobs join voidborn player:<player> if:<player.current_jobs.parse[name].contains[voidborn].not>
    - wait 1t
    - jobs join wizard player:<player> if:<player.current_jobs.parse[name].contains[wizard].not>
    - wait 1t
    - jobs join woodcutter player:<player> if:<player.current_jobs.parse[name].contains[woodcutter].not>