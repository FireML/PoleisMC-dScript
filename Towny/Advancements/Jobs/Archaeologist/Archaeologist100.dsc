Archaeologist100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Archaeologist100 icon:Diamond_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 100" x:5 y:2
        on reload scripts:
        - advancement id:Archaeologist100 icon:Diamond_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 100" x:5 y:2
        on server resources reloaded:
        - advancement id:Archaeologist100 icon:Diamond_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 100" x:5 y:2
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Archaeologist100].not> and <player.job[Archaeologist].level> >= 100:
            - advancement id:Archaeologist100 grant:<player>