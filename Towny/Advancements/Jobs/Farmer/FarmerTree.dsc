FarmerTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:FarmerTree parent:Jobs icon:COMPOSTER title:Farmer "description:<&color[#07ab80]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:9
        on reload scripts:
        - advancement id:FarmerTree parent:Jobs icon:COMPOSTER title:Farmer "description:<&color[#07ab80]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:9
        on server resources reloaded:
        - advancement id:FarmerTree parent:Jobs icon:COMPOSTER title:Farmer "description:<&color[#07ab80]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:9
        on player join:
        - if <player.has_advancement[denizen:Farmertree].not>:
            - advancement grant:<player> id:FarmerTree