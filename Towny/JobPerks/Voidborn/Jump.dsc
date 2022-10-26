JumpCommand:
    type: command
    name: jump
    description: Teleports the player to the block they're looking at
    usage: /jump
    permission: poleis.jobperk.jump
    script:
    - ratelimit <player> 10s
    - define jumploc <player.cursor_on_solid[50].highest.up[1].if_null[null]>
    - if <[jumploc]> == null:
        - narrate "<&c>No block in sight or it's too far away. <&lb>Max 50 blocks<&rb>"
    - else:
        - teleport <player> <[jumploc]>