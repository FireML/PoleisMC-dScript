Explorer100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Explorer100 icon:Diamond_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 100" x:5 y:8
        on reload scripts:
        - advancement id:Explorer100 icon:Diamond_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 100" x:5 y:8
        on server resources reloaded:
        - advancement id:Explorer100 icon:Diamond_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 100" x:5 y:8
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Explorer100].not> and <player.job[Explorer].level> >= 100:
            - advancement id:Explorer100 grant:<player>