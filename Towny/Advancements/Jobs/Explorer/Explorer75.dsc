Explorer75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer75 icon:GOLD_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 75" x:4 y:8
        on reload scripts:
        - advancement id:Explorer75 icon:GOLD_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 75" x:4 y:8
        on server resources reloaded:
        - advancement id:Explorer75 icon:GOLD_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 75" x:4 y:8
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Explorer75].not> and <player.job[Explorer].level> >= 75:
            - advancement id:Explorer75 grant:<player>