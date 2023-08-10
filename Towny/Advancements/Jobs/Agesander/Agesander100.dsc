Agesander100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AgesanderLoad100:
        - advancement id:Agesander100 icon:Diamond_BLOCK parent:AgesanderTree hidden:false frame:challenge "title:Agesander" "description:<&color[#f0551a]>Reach Level 100" x:5 y:1
        - register advancement
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Agesander100].not> and <player.job[Agesander].level> >= 100:
            - advancement id:Agesander100 grant:<player>