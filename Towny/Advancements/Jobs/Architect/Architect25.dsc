Architect25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect25 icon:COPPER_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 25" x:2 y:3
        on reload scripts:
        - advancement id:Architect25 icon:COPPER_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 25" x:2 y:3
        on server resources reloaded:
        - advancement id:Architect25 icon:COPPER_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 25" x:2 y:3
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Architect25].not> and <player.job[Architect].level> >= 25:
            - advancement id:Architect25 grant:<player>