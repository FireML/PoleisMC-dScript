Explorer25_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ExplorerLoad25:
        - advancement id:Explorer25 icon:COPPER_BLOCK parent:ExplorerTree hidden:false frame:challenge "title:Explorer" "description:<&color[#1e8005]>Reach Level 25" x:2 y:8
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Explorer25].not> and <player.job[Explorer].level> >= 25:
            - advancement id:Explorer25 grant:<player>