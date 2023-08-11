Seafarer50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:SeafarerLoad50:
        - advancement id:Seafarer50 icon:IRON_BLOCK parent:SeafarerTree hidden:false frame:challenge "title:Seafarer" "description:<&color[#0cfafa]>Reach Level 50" x:3 y:11
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Seafarer50].not> and <player.job[Seafarer].level> >= 50:
            - advancement id:Seafarer50 grant:<player>