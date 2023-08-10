Miner100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Miner100 icon:Diamond_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 100" x:5 y:10
        on reload scripts:
        - advancement id:Miner100 icon:Diamond_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 100" x:5 y:10
        on server resources reloaded:
        - advancement id:Miner100 icon:Diamond_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 100" x:5 y:10
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Miner100].not> and <player.job[Miner].level> >= 100:
            - advancement id:Miner100 grant:<player>