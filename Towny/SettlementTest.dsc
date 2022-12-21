TestSettlement:
    type: world
    debug: false
    events:
        on settlements settlement join:
        - announce to_ops "<context.resident> <context.state> <context.settlement>"
        on settlements settlement leave:
        - announce to_ops "<context.resident> <context.state> <context.settlement>"
        on player damages block with:item_flagged:instabreak:
        - if <context.material.name> != bedrock:
            - determine passively instabreak

Proc_Proc:
    type: procedure
    debug: false
    script:
    - determine <player.name>