Chemist75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chemist75 icon:GOLD_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 75" x:4 y:7
        on reload scripts:
        - advancement id:Chemist75 icon:GOLD_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 75" x:4 y:7
        on server resources reloaded:
        - advancement id:Chemist75 icon:GOLD_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 75" x:4 y:7
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chemist75].not> and <player.job[Chemist].level> >= 75:
            - advancement id:Chemist75 grant:<player>