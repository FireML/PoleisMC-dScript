Architect100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Architect100 icon:Diamond_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 100" x:5 y:3
        on reload scripts:
        - advancement id:Architect100 icon:Diamond_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 100" x:5 y:3
        on server resources reloaded:
        - advancement id:Architect100 icon:Diamond_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 100" x:5 y:3
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Architect100].not> and <player.job[Architect].level> >= 100:
            - advancement id:Architect100 grant:<player>