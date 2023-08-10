Archaeologist50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist50 icon:IRON_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 50" x:3 y:2
        on reload scripts:
        - advancement id:Archaeologist50 icon:IRON_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 50" x:3 y:2
        on server resources reloaded:
        - advancement id:Archaeologist50 icon:IRON_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 50" x:3 y:2
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Archaeologist50].not> and <player.job[Archaeologist].level> >= 50:
            - advancement id:Archaeologist50 grant:<player>