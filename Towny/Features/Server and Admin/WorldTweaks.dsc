RenderDistance_Tweaks:
    type: world
    events:
        on world loads:
        - if <context.world.name> == Resource_the_end || <context.world.name> == Kingdoms_the_end:
            - adjust <context.world> view_distance:12