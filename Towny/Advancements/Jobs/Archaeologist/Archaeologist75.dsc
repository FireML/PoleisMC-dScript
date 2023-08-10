Archaeologist75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist75 icon:GOLD_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 75" x:4 y:2
        on reload scripts:
        - advancement id:Archaeologist75 icon:GOLD_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 75" x:4 y:2
        on server resources reloaded:
        - advancement id:Archaeologist75 icon:GOLD_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 75" x:4 y:2
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Archaeologist75].not> and <player.job[Archaeologist].level> >= 75:
            - advancement id:Archaeologist75 grant:<player>