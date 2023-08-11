VoidKhaos50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:VoidKhaosLoad50:
        - advancement id:VoidKhaos50 icon:IRON_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 50" x:3 y:13
        on jobs player levels up job:
        - if <player.has_advancement[denizen:VoidKhaos50].not> and <player.job[VoidKhaos].level> >= 50:
            - advancement id:VoidKhaos50 grant:<player>