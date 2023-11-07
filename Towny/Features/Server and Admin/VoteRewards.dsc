VoteRewards_Command:
    type: command
    debug: false
    name: voterewards
    description: Gives the target player vote rewards
    usage: /voterewards [target]
    permission: poleis.admin.voterewards
    script:
    - define target <server.match_offline_player[<context.args.get[1].if_null[]>]>
    - if <[target].exists.not>:
        - narrate "<&c>Invalid Target Specified"
        - stop
    - execute as_server "av user <[target].name> addpoints 30"
    - execute as_server "cmi money give <[target].name> 25000"
    - execute as_server "crate give p RareCrate 2 <[target].name>"
    - give to:<[target].inventory> pt_spawnershard_3 quantity:2