Explorer50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer50 icon:IRON_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 50" x:3 y:8
        on reload scripts:
        - advancement id:Explorer50 icon:IRON_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 50" x:3 y:8
        on server resources reloaded:
        - advancement id:Explorer50 icon:IRON_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 50" x:3 y:8
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Explorer50].not> and <player.job[Explorer].level> >= 50:
            - advancement id:Explorer50 grant:<player>