ExplorerTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:ExplorerTree parent:Jobs icon:LEATHER_BOOTS title:Explorer "description:<&color[#1e8005]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:8
        on reload scripts:
        - advancement id:ExplorerTree parent:Jobs icon:LEATHER_BOOTS title:Explorer "description:<&color[#1e8005]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:8
        on server resources reloaded:
        - advancement id:ExplorerTree parent:Jobs icon:LEATHER_BOOTS title:Explorer "description:<&color[#1e8005]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:8
        on player join:
        - if <player.has_advancement[denizen:Explorertree].not>:
            - advancement grant:<player> id:ExplorerTree