Seafarer75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:SeafarerLoad75:
        - advancement id:Seafarer75 icon:GOLD_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 75" x:4 y:11
        on jobs player levels up Seafarer:
        - if <player.has_advancement[denizen:Seafarer75].not> && <context.job.level> >= 75:
            - advancement id:Seafarer75 grant:<player>