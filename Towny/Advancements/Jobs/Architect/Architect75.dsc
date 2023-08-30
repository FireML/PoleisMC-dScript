Architect75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ArchitectLoad75:
        - advancement id:Architect75 icon:GOLD_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 75" x:4 y:3
        on jobs player levels up Architect:
        - if <player.has_advancement[denizen:Architect75].not> && <context.job.level> >= 75:
            - advancement id:Architect75 grant:<player>