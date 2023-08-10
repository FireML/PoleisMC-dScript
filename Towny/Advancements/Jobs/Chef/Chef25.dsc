Chef25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chef25 icon:COPPER_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 25" x:2 y:6
        on reload scripts:
        - advancement id:Chef25 icon:COPPER_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 25" x:2 y:6
        on server resources reloaded:
        - advancement id:Chef25 icon:COPPER_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 25" x:2 y:6
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chef25].not> and <player.job[Chef].level> >= 25:
            - advancement id:Chef25 grant:<player>