Archaeologist25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist25 icon:COPPER_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 25" x:2 y:2
        on reload scripts:
        - advancement id:Archaeologist25 icon:COPPER_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 25" x:2 y:2
        on server resources reloaded:
        - advancement id:Archaeologist25 icon:COPPER_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 25" x:2 y:2
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Archaeologist25].not> and <player.job[Archaeologist].level> >= 25:
            - advancement id:Archaeologist25 grant:<player>