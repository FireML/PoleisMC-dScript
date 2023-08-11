FarmerTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:FarmerLoadtree:
        - advancement id:FarmerTree parent:Jobs icon:COMPOSTER title:Farmer "description:<&color[#07ab80]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:9
        on player join:
        - if <player.has_advancement[denizen:Farmertree].not>:
            - advancement grant:<player> id:FarmerTree