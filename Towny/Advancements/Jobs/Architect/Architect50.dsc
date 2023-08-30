Architect50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ArchitectLoad50:
        - advancement id:Architect50 icon:IRON_BLOCK parent:ArchitectTree hidden:false frame:challenge "title:Architect" "description:<&color[#9c17a6]>Reach Level 50" x:3 y:3
        on jobs player levels up Architect:
        - if <player.has_advancement[denizen:Architect50].not> && <context.job.level> >= 50:
            - advancement id:Architect50 grant:<player>