Aristos50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Aristos50 icon:GOLD_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 50" hidden:false frame:challenge parent:Aristos25 x:-6 y:4
        on reload scripts:
        - advancement id:Aristos50 icon:GOLD_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 50" hidden:false frame:challenge parent:Aristos25 x:-6 y:4
        on server resources reloaded:
        - advancement id:Aristos50 icon:GOLD_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 50" hidden:false frame:challenge parent:Aristos25 x:-6 y:4
        on player join:
        - if <player.has_advancement[denizen:Aristos50].not>:
            - advancement grant:<player> id:Aristos50