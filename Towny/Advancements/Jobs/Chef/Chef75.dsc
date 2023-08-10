Chef75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chef75 icon:GOLD_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 75" x:4 y:6
        on reload scripts:
        - advancement id:Chef75 icon:GOLD_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 75" x:4 y:6
        on server resources reloaded:
        - advancement id:Chef75 icon:GOLD_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 75" x:4 y:6
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chef75].not> and <player.job[Chef].level> >= 75:
            - advancement id:Chef75 grant:<player>