Chef100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Chef100 icon:Diamond_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 100" x:5 y:6
        on reload scripts:
        - advancement id:Chef100 icon:Diamond_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 100" x:5 y:6
        on server resources reloaded:
        - advancement id:Chef100 icon:Diamond_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 100" x:5 y:6
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chef100].not> and <player.job[Chef].level> >= 100:
            - advancement id:Chef100 grant:<player>