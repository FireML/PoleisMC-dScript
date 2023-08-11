MinerTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:MinerLoadtree:
        - advancement id:MinerTree parent:Jobs icon:DIAMOND_PICKAXE title:Miner "description:<&color[#858177]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:10
        on player join:
        - if <player.has_advancement[denizen:Minertree].not>:
            - advancement grant:<player> id:MinerTree