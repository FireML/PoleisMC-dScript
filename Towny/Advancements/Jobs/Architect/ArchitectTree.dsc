ArchitectTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ArchitectLoadtree:
        - advancement id:ArchitectTree parent:Jobs icon:BRICK_STAIRS title:Architect "description:<&color[#9c17a6]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:3
        on player join:
        - if <player.has_advancement[denizen:Architecttree].not>:
            - advancement grant:<player> id:ArchitectTree