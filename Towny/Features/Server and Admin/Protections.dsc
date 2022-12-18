Land_Protections:
    type: world
    debug: false
    events:
        on player changes farmland:
        - determine cancelled
        on enderman changes block:
        - determine cancelled
        on creeper explodes:
        - determine cancelled