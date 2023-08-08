Architect50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect50 icon:IRON_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 50" hidden:false frame:challenge parent:Architect25 x:-6 y:3
        on reload scripts:
        - advancement id:Architect50 icon:IRON_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 50" hidden:false frame:challenge parent:Architect25 x:-6 y:3
        on server resources reloaded:
        - advancement id:Architect50 icon:IRON_BLOCK "title:Architect" "description:<&color[#9c17a6]>Reached Level 50" hidden:false frame:challenge parent:Architect25 x:-6 y:3
        on player join:
        - if <player.has_advancement[denizen:Architect50].not>:
            - advancement grant:<player> id:Architect50