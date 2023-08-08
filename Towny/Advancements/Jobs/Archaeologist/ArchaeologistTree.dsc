ArchaeologistTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:ArchaeologistTree parent:Jobs icon:DIAMOND_SHOVEL title:<&b>Archaeologist "description:<&color[#b56e28]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:2
        on reload scripts:
        - advancement id:ArchaeologistTree parent:Jobs icon:DIAMOND_SHOVEL title:<&b>Archaeologist "description:<&color[#b56e28]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:2
        on server resources reloaded:
        - advancement id:ArchaeologistTree parent:Jobs icon:DIAMOND_SHOVEL title:<&b>Archaeologist "description:<&color[#b56e28]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:2
        on player join:
        - if <player.has_advancement[denizen:Archaeologisttree].not>:
            - advancement grant:<player> id:ArchaeologistTree