Seafarer25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Seafarer25 icon:COPPER_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 25" x:2 y:11
        on reload scripts:
        - advancement id:Seafarer25 icon:COPPER_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 25" x:2 y:11
        on server resources reloaded:
        - advancement id:Seafarer25 icon:COPPER_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 25" x:2 y:11
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Seafarer25].not> and <player.job[Seafarer].level> >= 25:
            - advancement id:Seafarer25 grant:<player>