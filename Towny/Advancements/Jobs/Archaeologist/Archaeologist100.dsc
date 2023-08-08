Archaeologist100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist100 icon:DIAMOND_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 100" hidden:false frame:challenge parent:Archaeologist75 x:-4 y:2
        on reload scripts:
        - advancement id:Archaeologist100 icon:DIAMOND_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 100" hidden:false frame:challenge parent:Archaeologist75 x:-4 y:2
        on server resources reloaded:
        - advancement id:Archaeologist100 icon:DIAMOND_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 100" hidden:false frame:challenge parent:Archaeologist75 x:-4 y:2
        on player join:
        - if <player.has_advancement[denizen:Archaeologist100].not>:
            - advancement grant:<player> id:Archaeologist100