Marathon_Handler:
    type: world
    events:
        on player steps on block flagged:marathon:
        - if <player.is_flying.not> && <player.is_inside_vehicle.not>:
            - flag server marathon.<player>.blocks:++