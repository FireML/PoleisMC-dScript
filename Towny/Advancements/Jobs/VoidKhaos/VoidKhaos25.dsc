VoidKhaos25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:VoidKhaos25 icon:COPPER_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 25" x:2 y:13
        on reload scripts:
        - advancement id:VoidKhaos25 icon:COPPER_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 25" x:2 y:13
        on server resources reloaded:
        - advancement id:VoidKhaos25 icon:COPPER_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 25" x:2 y:13
        on jobs player levels up job:
        - if <player.has_advancement[denizen:VoidKhaos25].not> and <player.job[VoidKhaos].level> >= 25:
            - advancement id:VoidKhaos25 grant:<player>