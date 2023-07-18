WorldTweaks_Handler:
    type: world
    debug: false
    events:
        after world loads:
        - gamerule <context.world> announceAdvancements false

        - if <context.world.name> == Resource_the_end || <context.world.name> == Kingdoms_the_end:
            - adjust <context.world> view_distance:12

        after player changes world to Resource_the_end:
        - define cuboid <cuboid[Resource_the_end,200,500,200,-200,-500,-200]>
        - if <player.location.is_within[<[cuboid]>]>:
            - flag <player> godmode expire:3s
        
        after player teleports:
        - stop if:<world[Resource_the_end].exists.not>
        - if <context.origin.world> == <world[Resource_the_end]> && <context.destination.world> == <world[Resource_the_end]>:
            - define cuboid <cuboid[Resource_the_end,200,500,200,-200,-500,-200]>
            - if <player.location.is_within[<[cuboid]>]>:
                - flag <player> godmode expire:3s
        
        on player damaged flagged:godmode:
        - determine cancelled

        on loot generates for:chest:
        - if <context.inventory.location.world.name> == Kingdoms_the_end:
            - determine cancelled
        
        on shulker dies:
        - if <context.entity.world.name> == Kingdoms_the_end:
            - determine passively NO_DROPS
            - determine passively NO_XP