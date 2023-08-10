Farmer100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Farmer100 icon:Diamond_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 100" x:5 y:9
        on reload scripts:
        - advancement id:Farmer100 icon:Diamond_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 100" x:5 y:9
        on server resources reloaded:
        - advancement id:Farmer100 icon:Diamond_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 100" x:5 y:9
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Farmer100].not> and <player.job[Farmer].level> >= 100:
            - advancement id:Farmer100 grant:<player>