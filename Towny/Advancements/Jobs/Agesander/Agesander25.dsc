Agesander25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Agesander25 icon:COPPER_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 25" hidden:false frame:challenge parent:AgesanderTree x:-7 y:1
        on reload scripts:
        - advancement id:Agesander25 icon:COPPER_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 25" hidden:false frame:challenge parent:AgesanderTree x:-7 y:1
        on server resources reloaded:
        - advancement id:Agesander25 icon:COPPER_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 25" hidden:false frame:challenge parent:AgesanderTree x:-7 y:1
        on player join:
        - if <player.has_advancement[denizen:Agesander25].not>:
            - advancement grant:<player> id:Agesander25