TestEvents:
    type: world
    debug: false
    events:
        on player damages block with:item_flagged:instabreak:
        - if <context.material.name> != bedrock:
            - determine passively instabreak
        on reload scripts:
        - announce to_ops "<&7><&o><&lb>Server<&co> Denizen Scripts Reloaded<&rb>"
        on emf fish caught:
        - announce "<player.name> caught a <context.rarity> <context.fish>"
        on cmi player changes nickname:
        - announce "<player.name>'s new nickname<&co> <context.nickname>"