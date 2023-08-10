Chemist100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chemist100 icon:Diamond_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 100" x:5 y:7
        on reload scripts:
        - advancement id:Chemist100 icon:Diamond_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 100" x:5 y:7
        on server resources reloaded:
        - advancement id:Chemist100 icon:Diamond_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 100" x:5 y:7
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chemist100].not> and <player.job[Chemist].level> >= 100:
            - advancement id:Chemist100 grant:<player>