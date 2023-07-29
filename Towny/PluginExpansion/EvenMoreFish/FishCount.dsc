FishCounter:
    type: world
    debug: false
    events:
        on emf fish caught:
        - flag server FishCaught.<player>:++
        - flag <player> FishCaught:++