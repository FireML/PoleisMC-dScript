Seafarer100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:SeafarerLoad100:
        - advancement id:Seafarer100 icon:DIAMOND_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 100" x:5 y:11
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Seafarer100].not> and <player.job[Seafarer].level> >= 100:
            - advancement id:Seafarer100 grant:<player>