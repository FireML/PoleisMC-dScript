Miner25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Miner25 icon:COPPER_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 25" x:2 y:10
        on reload scripts:
        - advancement id:Miner25 icon:COPPER_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 25" x:2 y:10
        on server resources reloaded:
        - advancement id:Miner25 icon:COPPER_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 25" x:2 y:10
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Miner25].not> and <player.job[Miner].level> >= 25:
            - advancement id:Miner25 grant:<player>