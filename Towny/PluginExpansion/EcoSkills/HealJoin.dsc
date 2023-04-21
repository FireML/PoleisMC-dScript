HealJoin:
    type: world
    events:
        after player join:
        - wait 1s
        - stop if:<player.max_health.is_less_than_or_equal_to[20]>
        - wait 5s
        - waituntil rate:2s <player.health> <= 20
        - heal <player>
        on player heals:
        - if <player.health> == 20:
            - heal <player>