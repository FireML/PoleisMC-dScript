Chemist25_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ChemistLoad25:
        - advancement id:Chemist25 icon:COPPER_BLOCK parent:ChemistTree hidden:false frame:challenge "title:Chemist" "description:<&color[#de5273]>Reach Level 25" x:2 y:7
        on jobs player levels up Chemist:
        - if <player.has_advancement[denizen:Chemist25].not> && <context.job.level> >= 25:
            - advancement id:Chemist25 grant:<player>