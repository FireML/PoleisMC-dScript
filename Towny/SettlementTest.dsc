TestSettlement:
    type: world
    debug: false
    events:
        on settlements settlement join:
        - announce to_ops "<context.resident> <context.state> <context.settlement>"
        on settlements settlement leave:
        - announce to_ops "<context.resident> <context.state> <context.settlement>"
        on player damages !bedrock with:item_flagged:instabreak:
        - determine instabreak

Proc_Proc:
    type: procedure
    script:
    - determine <player.name>
