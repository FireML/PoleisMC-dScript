VoidKhaosTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:VoidKhaosLoadtree:
        - advancement id:VoidKhaosTree parent:Jobs icon:DRAGON_BREATH title:VoidKhaos "description:<&color[#9d00a8]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:13
        on player join:
        - if <player.has_advancement[denizen:VoidKhaostree].not>:
            - advancement grant:<player> id:VoidKhaosTree