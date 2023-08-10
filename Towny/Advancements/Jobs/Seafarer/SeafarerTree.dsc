SeafarerTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:SeafarerTree parent:Jobs icon:FISHING_ROD title:Seafarer "description:<&color[#0cfafa]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:11
        on reload scripts:
        - advancement id:SeafarerTree parent:Jobs icon:FISHING_ROD title:Seafarer "description:<&color[#0cfafa]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:11
        on server resources reloaded:
        - advancement id:SeafarerTree parent:Jobs icon:FISHING_ROD title:Seafarer "description:<&color[#0cfafa]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:11
        on player join:
        - if <player.has_advancement[denizen:Seafarertree].not>:
            - advancement grant:<player> id:SeafarerTree