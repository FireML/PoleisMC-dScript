Farmer75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Farmer75 icon:GOLD_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 75" x:4 y:9
        on reload scripts:
        - advancement id:Farmer75 icon:GOLD_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 75" x:4 y:9
        on server resources reloaded:
        - advancement id:Farmer75 icon:GOLD_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 75" x:4 y:9
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Farmer75].not> and <player.job[Farmer].level> >= 75:
            - advancement id:Farmer75 grant:<player>