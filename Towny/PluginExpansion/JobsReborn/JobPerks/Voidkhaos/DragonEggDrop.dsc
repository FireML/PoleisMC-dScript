DragonEggDrop_Handler:
    type: world
    debug: false
    events:
        on player kills ender_dragon permission:poleis.jobperk.voidkhaos.3:
        - if <util.random.int[1].to[10]> == 1:
            - drop dragon_egg <context.entity.location>