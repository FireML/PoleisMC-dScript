VoidKhaos100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:VoidKhaos100 icon:Diamond_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 100" x:5 y:13
        on reload scripts:
        - advancement id:VoidKhaos100 icon:Diamond_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 100" x:5 y:13
        on server resources reloaded:
        - advancement id:VoidKhaos100 icon:Diamond_BLOCK parent:VoidKhaosTree hidden:false frame:challenge "title:VoidKhaos" "description:<&color[#9d00a8]>Reach Level 100" x:5 y:13
        on jobs player levels up job:
        - if <player.has_advancement[denizen:VoidKhaos100].not> and <player.job[VoidKhaos].level> >= 100:
            - advancement id:VoidKhaos100 grant:<player>