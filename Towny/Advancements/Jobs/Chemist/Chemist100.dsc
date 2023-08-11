Chemist100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ChemistLoad100:
        - advancement id:Chemist100 icon:DIAMOND_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 100" x:5 y:7
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chemist100].not> and <player.job[Chemist].level> >= 100:
            - advancement id:Chemist100 grant:<player>