Explorer75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer75 icon:GOLD_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 75" hidden:false frame:challenge parent:Explorer50 x:-5 y:8
        on reload scripts:
        - advancement id:Explorer75 icon:GOLD_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 75" hidden:false frame:challenge parent:Explorer50 x:-5 y:8
        on server resources reloaded:
        - advancement id:Explorer75 icon:GOLD_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 75" hidden:false frame:challenge parent:Explorer50 x:-5 y:8
        on player join:
        - if <player.has_advancement[denizen:Explorer75].not>:
            - advancement grant:<player> id:Explorer75