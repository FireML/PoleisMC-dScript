ChefTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:ChefTree parent:Jobs icon:COOKED_BEEF title:Chef "description:<&color[#b09f71]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:6
        on reload scripts:
        - advancement id:ChefTree parent:Jobs icon:COOKED_BEEF title:Chef "description:<&color[#b09f71]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:6
        on server resources reloaded:
        - advancement id:ChefTree parent:Jobs icon:COOKED_BEEF title:Chef "description:<&color[#b09f71]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:6
        on player join:
        - if <player.has_advancement[denizen:Cheftree].not>:
            - advancement grant:<player> id:ChefTree