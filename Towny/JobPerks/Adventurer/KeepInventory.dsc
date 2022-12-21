Adventurer_KeepInventory:
    type: world
    debug: false
    events:
        on player dies permission:poleis.jobperk.adventurer.adventurer.keepinventory:
        - determine passively KEEP_INV
        - determine passively KEEP_LEVEL
        - determine passively NO_DROPS
        - determine passively NO_XP