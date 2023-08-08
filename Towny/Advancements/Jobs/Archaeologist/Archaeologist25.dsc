Archaeologist25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist25 icon:COPPER_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 25" hidden:false frame:challenge parent:ArchaeologistTree x:-7 y:2
        on reload scripts:
        - advancement id:Archaeologist25 icon:COPPER_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 25" hidden:false frame:challenge parent:ArchaeologistTree x:-7 y:2
        on server resources reloaded:
        - advancement id:Archaeologist25 icon:COPPER_BLOCK "title:Archaeologist" "description:<&color[#b56e28]>Reached Level 25" hidden:false frame:challenge parent:ArchaeologistTree x:-7 y:2
        on player join:
        - if <player.has_advancement[denizen:Archaeologist25].not>:
            - advancement grant:<player> id:Archaeologist25