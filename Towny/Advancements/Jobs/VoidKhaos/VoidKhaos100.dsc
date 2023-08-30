VoidKhaos100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:VoidKhaosLoad100:
        - advancement id:VoidKhaos100 icon:DIAMOND_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 100" x:5 y:13
        on jobs player levels up VoidKhaos:
        - if <player.has_advancement[denizen:VoidKhaos100].not> && <context.job.level> >= 100:
            - advancement id:VoidKhaos100 grant:<player>