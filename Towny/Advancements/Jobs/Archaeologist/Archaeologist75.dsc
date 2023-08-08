Archaeologist75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist75 icon:GOLD_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 75" hidden:false frame:challenge parent:Archaeologist50 x:-5 y:2
        on reload scripts:
        - advancement id:Archaeologist75 icon:GOLD_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 75" hidden:false frame:challenge parent:Archaeologist50 x:-5 y:2
        on server resources reloaded:
        - advancement id:Archaeologist75 icon:GOLD_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 75" hidden:false frame:challenge parent:Archaeologist50 x:-5 y:2
        on player join:
        - if <player.has_advancement[denizen:Archaeologist75].not>:
            - advancement grant:<player> id:Archaeologist75