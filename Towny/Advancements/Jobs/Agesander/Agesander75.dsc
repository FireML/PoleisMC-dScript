Agesander75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Agesander75 icon:GOLD_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 75" hidden:false frame:challenge parent:Agesander50 x:-5 y:1
        on reload scripts:
        - advancement id:Agesander75 icon:GOLD_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 75" hidden:false frame:challenge parent:Agesander50 x:-5 y:1
        on server resources reloaded:
        - advancement id:Agesander75 icon:GOLD_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 75" hidden:false frame:challenge parent:Agesander50 x:-5 y:1
        on player join:
        - if <player.has_advancement[denizen:Agesander75].not>:
            - advancement grant:<player> id:Agesander75