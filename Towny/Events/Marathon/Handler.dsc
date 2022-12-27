Marathon_Handler:
    type: world
    events:
        on player steps on block flagged:marathon:
        - if <player.is_flying.not> && <player.is_inside_vehicle.not>:
            - flag player marathon.blocks:++
        after player joins flagged:!marathon server_flagged:marathon:
        - narrate <empty>
        - narrate "<&e>A marathon event is occuring. (Time Left<&co> <server.flag_expiration[marathon].from_now.formatted>)"
        - narrate "<>"