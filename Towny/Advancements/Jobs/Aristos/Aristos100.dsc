Aristos100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Aristos100 icon:DIAMOND_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 100" hidden:false frame:challenge parent:Aristos75 x:-4 y:4
        on reload scripts:
        - advancement id:Aristos100 icon:DIAMOND_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 100" hidden:false frame:challenge parent:Aristos75 x:-4 y:4
        on server resources reloaded:
        - advancement id:Aristos100 icon:DIAMOND_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 100" hidden:false frame:challenge parent:Aristos75 x:-4 y:4
        on player join:
        - if <player.has_advancement[denizen:Aristos100].not>:
            - advancement grant:<player> id:Aristos100