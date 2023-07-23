FarmHopper_Command:
    type: command
    name: farmhopper
    description: Gives a player 1 farmer hopper
    usage: /farmhopper [player]
    permission: poleis.console.farmhopper
    script:
    - if <context.source_type> != server:
        - stop
    - stop if:<context.args.first.exists.not>
    - define __player <server.match_offline_player[<context.args.first>]>
    - if <player.exists> && <player.has_flag[console.FarmHopperCooldown].not>:
        - execute as_server "uh admin give <player.name> farmerchunk 1"
        - take iteminhand quantity:1
        - flag <player> console.FarmHopperCooldown expire:1t