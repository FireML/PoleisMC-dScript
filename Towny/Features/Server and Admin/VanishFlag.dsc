VanishFlag:
    type: world
    events:
        on vanish command:
        - if <player.has_flag[Vanished]>:
            - flag <player> Vanished:!
        - else:
            - flag <player> Vanished
        on v command:
        - if <player.has_flag[Vanished]>:
            - flag <player> Vanished:!
        - else:
            - flag <player> Vanished
        on cmi command:
        - stop if:<context.args.get[1].equals[vanish].not>
        - if <player.has_flag[Vanished]>:
            - flag <player> Vanished:!
        - else:
            - flag <player> Vanished