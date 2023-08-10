Architect50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect50 icon:IRON_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 50" x:3 y:3
        on reload scripts:
        - advancement id:Architect50 icon:IRON_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 50" x:3 y:3
        on server resources reloaded:
        - advancement id:Architect50 icon:IRON_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 50" x:3 y:3
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Architect50].not> and <player.job[Architect].level> >= 50:
            - advancement id:Architect50 grant:<player>