Seafarer75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Seafarer75 icon:GOLD_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 75" x:4 y:11
        on reload scripts:
        - advancement id:Seafarer75 icon:GOLD_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 75" x:4 y:11
        on server resources reloaded:
        - advancement id:Seafarer75 icon:GOLD_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 75" x:4 y:11
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Seafarer75].not> and <player.job[Seafarer].level> >= 75:
            - advancement id:Seafarer75 grant:<player>