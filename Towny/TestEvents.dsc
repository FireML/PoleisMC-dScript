TestEvents:
    type: world
    debug: false
    events:
        on player damages block with:item_flagged:instabreak:
        - if <context.material.name> != bedrock:
            - determine passively instabreak