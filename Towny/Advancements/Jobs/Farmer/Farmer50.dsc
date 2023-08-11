Farmer50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:FarmerLoad50:
        - advancement id:Farmer50 icon:IRON_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 50" x:3 y:9
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Farmer50].not> and <player.job[Farmer].level> >= 50:
            - advancement id:Farmer50 grant:<player>