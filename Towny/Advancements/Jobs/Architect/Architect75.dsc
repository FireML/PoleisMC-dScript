Architect75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect75 icon:GOLD_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 75" hidden:false frame:challenge parent:Architect50 x:-5 y:3
        on reload scripts:
        - advancement id:Architect75 icon:GOLD_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 75" hidden:false frame:challenge parent:Architect50 x:-5 y:3
        on server resources reloaded:
        - advancement id:Architect75 icon:GOLD_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 75" hidden:false frame:challenge parent:Architect50 x:-5 y:3
        on player join:
        - if <player.has_advancement[denizen:Architect75].not>:
            - advancement grant:<player> id:Architect75