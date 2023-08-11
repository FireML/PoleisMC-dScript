Explorer100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ExplorerLoad100:
        - advancement id:Explorer100 icon:DIAMOND_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 100" x:5 y:8
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Explorer100].not> and <player.job[Explorer].level> >= 100:
            - advancement id:Explorer100 grant:<player>