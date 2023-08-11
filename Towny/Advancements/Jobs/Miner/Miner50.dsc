Miner50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:MinerLoad50:
        - advancement id:Miner50 icon:IRON_BLOCK parent:MinerTree hidden:false frame:challenge "title:Miner" "description:<&color[#858177]>Reach Level 50" x:3 y:10
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Miner50].not> and <player.job[Miner].level> >= 50:
            - advancement id:Miner50 grant:<player>