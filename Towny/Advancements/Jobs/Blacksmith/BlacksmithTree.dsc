BlacksmithTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:BlacksmithTree parent:Jobs icon:FURNACE title:Blacksmith "description:<&color[#c4a602]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:5
        on reload scripts:
        - advancement id:BlacksmithTree parent:Jobs icon:FURNACE title:Blacksmith "description:<&color[#c4a602]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:5
        on server resources reloaded:
        - advancement id:BlacksmithTree parent:Jobs icon:FURNACE title:Blacksmith "description:<&color[#c4a602]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:5
        on player join:
        - if <player.has_advancement[denizen:Blacksmithtree].not>:
            - advancement grant:<player> id:BlacksmithTree