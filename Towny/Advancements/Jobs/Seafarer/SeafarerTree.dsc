SeafarerTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:SeafarerLoadtree:
        - advancement id:SeafarerTree parent:Jobs icon:FISHING_ROD title:Seafarer "description:<&color[#0cfafa]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:11
        on player join:
        - if <player.has_advancement[denizen:Seafarertree].not>:
            - advancement grant:<player> id:SeafarerTree