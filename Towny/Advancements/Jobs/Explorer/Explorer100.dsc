Explorer100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer100 icon:DIAMOND_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 100" hidden:false frame:challenge parent:Explorer75 x:-4 y:8
        on reload scripts:
        - advancement id:Explorer100 icon:DIAMOND_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 100" hidden:false frame:challenge parent:Explorer75 x:-4 y:8
        on server resources reloaded:
        - advancement id:Explorer100 icon:DIAMOND_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 100" hidden:false frame:challenge parent:Explorer75 x:-4 y:8
        on player join:
        - if <player.has_advancement[denizen:Explorer100].not>:
            - advancement grant:<player> id:Explorer100