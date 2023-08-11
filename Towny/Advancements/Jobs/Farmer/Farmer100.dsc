Farmer100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:FarmerLoad100:
        - advancement id:Farmer100 icon:DIAMOND_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 100" x:5 y:9
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Farmer100].not> and <player.job[Farmer].level> >= 100:
            - advancement id:Farmer100 grant:<player>