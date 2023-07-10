WorldTweaks_Handler:
    type: world
    debug: false
    events:
        on world loads:
        - if <context.world.name> == Resource_the_end:
            - adjust <context.world> view_distance:12

        - if <context.world.name> == Kingdoms_the_end:
            - adjust <context.world> view_distance:12

        on loot generates for:chest:
        - if <context.inventory.location.world.name> == Kingdoms_the_end:
            - determine cancelled
        
        on shulker dies:
        - if <context.entity.world.name> == Kingdoms_the_end:
            - determine passively NO_DROPS
            - determine passively NO_XP