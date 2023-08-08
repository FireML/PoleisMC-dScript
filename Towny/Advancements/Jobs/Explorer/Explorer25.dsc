Explorer25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer25 icon:COPPER_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 25" hidden:false frame:challenge parent:ExplorerTree x:-7 y:8
        on reload scripts:
        - advancement id:Explorer25 icon:COPPER_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 25" hidden:false frame:challenge parent:ExplorerTree x:-7 y:8
        on server resources reloaded:
        - advancement id:Explorer25 icon:COPPER_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 25" hidden:false frame:challenge parent:ExplorerTree x:-7 y:8
        on player join:
        - if <player.has_advancement[denizen:Explorer25].not>:
            - advancement grant:<player> id:Explorer25