Chemist25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chemist25 icon:COPPER_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 25" x:2 y:7
        on reload scripts:
        - advancement id:Chemist25 icon:COPPER_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 25" x:2 y:7
        on server resources reloaded:
        - advancement id:Chemist25 icon:COPPER_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 25" x:2 y:7
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chemist25].not> and <player.job[Chemist].level> >= 25:
            - advancement id:Chemist25 grant:<player>