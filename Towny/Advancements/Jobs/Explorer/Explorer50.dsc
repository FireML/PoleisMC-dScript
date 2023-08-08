Explorer50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer50 icon:IRON_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 50" hidden:false frame:challenge parent:Explorer25 x:-6 y:8
        on reload scripts:
        - advancement id:Explorer50 icon:IRON_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 50" hidden:false frame:challenge parent:Explorer25 x:-6 y:8
        on server resources reloaded:
        - advancement id:Explorer50 icon:IRON_BLOCK "title:Explorer" "description:<&color[#1e8005]>Reached Level 50" hidden:false frame:challenge parent:Explorer25 x:-6 y:8
        on player join:
        - if <player.has_advancement[denizen:Explorertree].not>:
            - advancement grant:<player> id:Explorer50