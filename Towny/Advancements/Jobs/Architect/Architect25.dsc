Architect25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect25 icon:COPPER_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 25" hidden:false frame:challenge parent:ArchitectTree x:-7 y:3
        on reload scripts:
        - advancement id:Architect25 icon:COPPER_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 25" hidden:false frame:challenge parent:ArchitectTree x:-7 y:3
        on server resources reloaded:
        - advancement id:Architect25 icon:COPPER_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 25" hidden:false frame:challenge parent:ArchitectTree x:-7 y:3
        on player join:
        - if <player.has_advancement[denizen:Architect25].not>:
            - advancement grant:<player> id:Architect25