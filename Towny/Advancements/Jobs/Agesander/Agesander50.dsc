Agesander50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AgesanderLoad50:
        - advancement id:Agesander50 icon:IRON_BLOCK parent:AgesanderTree hidden:false frame:challenge "title:Agesander" "description:<&color[#f0551a]>Reach Level 50" x:3 y:1
        - register advancement
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Agesander50].not> and <player.job[Agesander].level> >= 50:
            - advancement id:Agesander50 grant:<player>