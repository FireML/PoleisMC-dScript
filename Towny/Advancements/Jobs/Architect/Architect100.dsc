Architect100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ArchitectLoad100:
        - advancement id:Architect100 icon:DIAMOND_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 100" x:5 y:3
        on jobs player levels up Architect:
        - if <player.has_advancement[denizen:Architect100].not> && <context.job.level> >= 100:
            - advancement id:Architect100 grant:<player>