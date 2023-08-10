Farmer25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Farmer25 icon:COPPER_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 25" x:2 y:9
        on reload scripts:
        - advancement id:Farmer25 icon:COPPER_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 25" x:2 y:9
        on server resources reloaded:
        - advancement id:Farmer25 icon:COPPER_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 25" x:2 y:9
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Farmer25].not> and <player.job[Farmer].level> >= 25:
            - advancement id:Farmer25 grant:<player>