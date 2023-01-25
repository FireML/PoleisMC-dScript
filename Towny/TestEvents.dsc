TestEvents:
    type: world
    debug: false
    events:
        on player damages block with:item_flagged:instabreak:
        - if <context.material.name> != bedrock:
            - determine passively instabreak
        on reload scripts:
        - announce to_ops "<server.flag[ServerName]> <&7>» <&b>Denizen Scripts Reloaded"