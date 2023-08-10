VoidKhaos75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:VoidKhaos75 icon:GOLD_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 75" x:4 y:13
        on reload scripts:
        - advancement id:VoidKhaos75 icon:GOLD_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 75" x:4 y:13
        on server resources reloaded:
        - advancement id:VoidKhaos75 icon:GOLD_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 75" x:4 y:13
        on jobs player levels up job:
        - if <player.has_advancement[denizen:VoidKhaos75].not> and <player.job[VoidKhaos].level> >= 75:
            - advancement id:VoidKhaos75 grant:<player>