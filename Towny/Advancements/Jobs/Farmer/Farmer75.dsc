Farmer75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:FarmerLoad75:
        - advancement id:Farmer75 icon:GOLD_BLOCK parent:FarmerTree hidden:false frame:challenge "title:Farmer" "description:<&color[#07ab80]>Reach Level 75" x:4 y:9
        on jobs player levels up Farmer:
        - if <player.has_advancement[denizen:Farmer75].not> && <context.job.level> >= 75:
            - advancement id:Farmer75 grant:<player>