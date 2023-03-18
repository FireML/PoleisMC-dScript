Aristos_BiggerHives_Handler:
    type: world
    debug: false
    events:
        on player places beehive|bee_nest permission:poleis.jobperk.aristos.2:
        - adjust <context.location> hive_max_bees:10