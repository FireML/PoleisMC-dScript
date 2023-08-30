Chef25_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ChefLoad25:
        - advancement id:Chef25 icon:COPPER_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 25" x:2 y:6
        on jobs player levels up Chef:
        - if <player.has_advancement[denizen:Chef25].not> && <context.job.level> >= 25:
            - advancement id:Chef25 grant:<player>