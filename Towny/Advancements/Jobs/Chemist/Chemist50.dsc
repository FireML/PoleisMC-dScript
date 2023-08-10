Chemist50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chemist50 icon:IRON_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 50" x:3 y:7
        on reload scripts:
        - advancement id:Chemist50 icon:IRON_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 50" x:3 y:7
        on server resources reloaded:
        - advancement id:Chemist50 icon:IRON_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 50" x:3 y:7
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chemist50].not> and <player.job[Chemist].level> >= 50:
            - advancement id:Chemist50 grant:<player>