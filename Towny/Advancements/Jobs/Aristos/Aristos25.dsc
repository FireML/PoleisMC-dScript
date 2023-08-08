Aristos25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Aristos25 icon:COPPER_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 25" hidden:false frame:challenge parent:AristosTree x:-7 y:4
        on reload scripts:
        - advancement id:Aristos25 icon:COPPER_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 25" hidden:false frame:challenge parent:AristosTree x:-7 y:4
        on server resources reloaded:
        - advancement id:Aristos25 icon:COPPER_BLOCK "title:Aristos" "description:<&color[#eba937]>Reached Level 25" hidden:false frame:challenge parent:AristosTree x:-7 y:4
        on player join:
        - if <player.has_advancement[denizen:Aristos25].not>:
            - advancement grant:<player> id:Aristos25