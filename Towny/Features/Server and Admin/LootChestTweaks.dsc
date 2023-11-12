LootChestTweaks_Handler:
    type: world
    debug: false
    events:
        on loot generates:
        - if <context.loot_table_id> == chests/shipwreck_map:
            - define items <context.items>
            - if <util.random_chance[30]>:
                - define items:+:nautilus_shell
            - if <util.random_chance[10]>:
                - define items:+:trident
            - determine LOOT:<[items]>