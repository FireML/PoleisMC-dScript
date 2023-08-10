Agesander75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AgesanderLoad75:
        - advancement id:Agesander75 icon:GOLD_BLOCK parent:AgesanderTree hidden:false frame:challenge "title:Agesander" "description:<&color[#f0551a]>Reach Level 75" x:4 y:1
        - register advancement
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Agesander75].not> and <player.job[Agesander].level> >= 75:
            - advancement id:Agesander75 grant:<player>