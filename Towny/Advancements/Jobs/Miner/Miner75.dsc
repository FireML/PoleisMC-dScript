Miner75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:MinerLoad75:
        - advancement id:Miner75 icon:GOLD_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 75" x:4 y:10
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Miner75].not> and <player.job[Miner].level> >= 75:
            - advancement id:Miner75 grant:<player>