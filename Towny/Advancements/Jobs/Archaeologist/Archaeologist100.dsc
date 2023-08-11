Archaeologist100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ArchaeologistLoad100:
        - advancement id:Archaeologist100 icon:DIAMOND_BLOCK parent:ArchaeologistTree hidden:false frame:challenge "title:Archaeologist" "description:<&color[#b56e28]>Reach Level 100" x:5 y:2
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Archaeologist100].not> and <player.job[Archaeologist].level> >= 100:
            - advancement id:Archaeologist100 grant:<player>