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
    usage: /jja [auto]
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
            - narrate "<&f>You have enabled Jobs Auto Join"
            - inject JobsJoinAll_Task
    - else:
        - if <player.current_jobs.size> == <jobs.size>:
            - narrate "<&f>You are already in all jobs"
            - stop
        - narrate "<&f>You have joined all jobs"
        - inject JobsJoinAll_Task

JobsJoinAll_Task:
    type: task
    debug: false
    script:
    - foreach <jobs.parse[name]> as:job:
        - wait 1t
        - jobs join <[job]> player:<player> if:<player.current_jobs.parse[name].contains[<[job]>].not>
