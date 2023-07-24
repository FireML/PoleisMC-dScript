CheapHopper_Command:
    type: command
    name: cheaphopper
    description: Gives a player 1 cheap chunk hopper
    usage: /cheaphopper [player]
    permission: poleis.console.cheaphopper
    script:
    - if <context.source_type> != server:
        - stop
    - stop if:<context.args.first.exists.not>
    - define __player <server.match_offline_player[<context.args.first>]>
    - if <player.exists> && <player.has_flag[console.CheapHopperCooldown].not>:
        - execute as_server "uh admin give <player.name> cheaperchunk 1"
        - take iteminhand quantity:1
        - flag <player> console.CheapHopperCooldown expire:1t