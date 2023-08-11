Miner100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:MinerLoad100:
        - advancement id:Miner100 icon:DIAMOND_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 100" x:5 y:10
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Miner100].not> and <player.job[Miner].level> >= 100:
            - advancement id:Miner100 grant:<player>