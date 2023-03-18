Archaeologist_BetterMending_Handler:
    type: world
    debug: false
    events:
        on player mends *_shovel permission:poleis.jobperk.archaeologist.2:
        - determine <context.repair_amount.mul[2]>