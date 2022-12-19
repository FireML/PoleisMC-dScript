YeetEverything:
    type: command
    name: yeeteverything
    description: Resets all player data
    usage: /yeeteverything
    permission: poleis.admin.yeeteverything
    script:
    - foreach <server.players> as:yeeted:
        - wait 1t
        - execute as_server "lp user <[yeeted].name> clear"
        - foreach <jobs.parse[name]> as:job:
            - execute as_server "jobs level <[yeeted].name> <[job]> set 0"
            - execute as_server "jobs exp <[yeeted].name> <[job]> 0"
            - jobs quit <[job]> player:<[yeeted]> if:<[yeeted].current_jobs.parse[name].contains[<[job]>]>
        - execute as_server "ah purge <[yeeted].name>"