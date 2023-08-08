Agesander100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Agesander100 icon:DIAMOND_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 100" hidden:false frame:challenge parent:Agesander75 x:-4 y:1
        on reload scripts:
        - advancement id:Agesander100 icon:DIAMOND_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 100" hidden:false frame:challenge parent:Agesander75 x:-4 y:1
        on server resources reloaded:
        - advancement id:Agesander100 icon:DIAMOND_BLOCK "title:Agesander" "description:<&color[#f0551a]>Reached Level 100" hidden:false frame:challenge parent:Agesander75 x:-4 y:1
        on player join:
        - if <player.has_advancement[denizen:Agesander100].not>:
            - advancement grant:<player> id:Agesander100