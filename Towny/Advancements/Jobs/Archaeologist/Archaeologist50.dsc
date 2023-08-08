Archaeologist50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist50 icon:IRON_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 50" hidden:false frame:challenge parent:Archaeologist25 x:-6 y:2
        on reload scripts:
        - advancement id:Archaeologist50 icon:IRON_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 50" hidden:false frame:challenge parent:Archaeologist25 x:-6 y:2
        on server resources reloaded:
        - advancement id:Archaeologist50 icon:IRON_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 50" hidden:false frame:challenge parent:Archaeologist25 x:-6 y:2
        on player join:
        - if <player.has_advancement[denizen:Archaeologist50].not>:
            - advancement grant:<player> id:Archaeologist50