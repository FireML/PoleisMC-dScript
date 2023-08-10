Agesander25_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AgesanderLoad25:
        - advancement id:Agesander25 icon:COPPER_BLOCK parent:AgesanderTree hidden:false frame:challenge "title:Agesander" "description:<&color[#f0551a]>Reach Level 25" x:2 y:1
        - register advancement
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Agesander25].not> and <player.job[Agesander].level> >= 25:
            - advancement id:Agesander25 grant:<player>