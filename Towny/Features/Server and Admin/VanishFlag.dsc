VanishFlag:
    type: world
    debug: false
    events:
        on cmi command:
        - stop if:<context.args.get[1].equals[vanish].not>
        - stop if:<context.args.size.is[or_more].than[2]>
        - if <player.has_flag[Vanished]>:
            - flag <player> Vanished:!
        - else:
            - flag <player> Vanished