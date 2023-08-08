Aristos75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Aristos75 icon:GOLD_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 75" hidden:false frame:challenge parent:Aristos50 x:-5 y:4
        on reload scripts:
        - advancement id:Aristos75 icon:GOLD_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 75" hidden:false frame:challenge parent:Aristos50 x:-5 y:4
        on server resources reloaded:
        - advancement id:Aristos75 icon:GOLD_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 75" hidden:false frame:challenge parent:Aristos50 x:-5 y:4
        on player join:
        - if <player.has_advancement[denizen:Aristos75].not>:
            - advancement grant:<player> id:Aristos75