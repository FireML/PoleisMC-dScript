Seafarer100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Seafarer100 icon:Diamond_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 100" x:5 y:11
        on reload scripts:
        - advancement id:Seafarer100 icon:Diamond_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 100" x:5 y:11
        on server resources reloaded:
        - advancement id:Seafarer100 icon:Diamond_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 100" x:5 y:11
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Seafarer100].not> and <player.job[Seafarer].level> >= 100:
            - advancement id:Seafarer100 grant:<player>