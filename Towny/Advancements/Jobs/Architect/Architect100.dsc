Architect100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect100 icon:DIAMOND_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 100" hidden:false frame:challenge parent:Architect75 x:-4 y:3
        on reload scripts:
        - advancement id:Architect100 icon:DIAMOND_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 100" hidden:false frame:challenge parent:Architect75 x:-4 y:3
        on server resources reloaded:
        - advancement id:Architect100 icon:DIAMOND_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 100" hidden:false frame:challenge parent:Architect75 x:-4 y:3
        on player join:
        - if <player.has_advancement[denizen:Architect100].not>:
            - advancement grant:<player> id:Architect100