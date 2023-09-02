WorldTweaks_Handler:
    type: world
    debug: false
    events:
        after server start:
        - foreach <server.worlds> as:world:
            - gamerule <[world]> announceAdvancements false
            - if <[world].name> == Resource_the_end || <[world].name> == Kingdoms_the_end:
                - adjust <[world]> view_distance:12
            - if <[world].name.starts_with[Kingdoms]>:
                - gamerule <[world]> doInsomnia false
        
        after script reload:
        - foreach <server.worlds> as:world:
            - gamerule <[world]> announceAdvancements false
            - if <[world].name> == Resource_the_end || <[world].name> == Kingdoms_the_end:
                - adjust <[world]> view_distance:12
            - if <[world].name.starts_with[Kingdoms]>:
                - gamerule <[world]> doInsomnia false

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