ArchaeologistTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:ArchaeologistTree parent:Jobs icon:DIAMOND_SHOVEL title:Archaeologist "description:<&color[#b56e28]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:2
        on reload scripts:
        - advancement id:ArchaeologistTree parent:Jobs icon:DIAMOND_SHOVEL title:Archaeologist "description:<&color[#b56e28]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:2
        on server resources reloaded:
        - advancement id:ArchaeologistTree parent:Jobs icon:DIAMOND_SHOVEL title:Archaeologist "description:<&color[#b56e28]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:2
        on player join:
        - if <player.has_advancement[denizen:Archaeologisttree].not>:
            - advancement grant:<player> id:ArchaeologistTree