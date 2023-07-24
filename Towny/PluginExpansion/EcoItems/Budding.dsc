Budding_Command:
    type: command
    name: budding
    description: Gives a player 1 budding amethyst
    usage: /budding [player]
    permission: poleis.console.budding
    script:
    - if <context.source_type> != server:
        - stop
    - stop if:<context.args.first.exists.not>
    - define __player <server.match_offline_player[<context.args.first>]>
    - if <player.exists> && <player.has_flag[console.BuddingCooldown].not>:
        - give budding_amethyst to:<player.inventory> quantity:1
        - take iteminhand quantity:1
        - flag <player> console.BuddingCooldown expire:1t