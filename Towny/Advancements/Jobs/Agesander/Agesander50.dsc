Agesander50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Agesander50 icon:IRON_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 50" hidden:false frame:challenge parent:Agesander25 x:-6 y:1
        on reload scripts:
        - advancement id:Agesander50 icon:IRON_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 50" hidden:false frame:challenge parent:Agesander25 x:-6 y:1
        on server resources reloaded:
        - advancement id:Agesander50 icon:IRON_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 50" hidden:false frame:challenge parent:Agesander25 x:-6 y:1
        on player join:
        - if <player.has_advancement[denizen:Agesander50].not>:
            - advancement grant:<player> id:Agesander50