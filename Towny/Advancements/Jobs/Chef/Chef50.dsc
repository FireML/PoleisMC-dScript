Chef50_Advancement:
    type: world
    debug: false
    events:
        on custom event id:ChefLoad50:
        - advancement id:Chef50 icon:IRON_BLOCK parent:ChefTree hidden:false frame:challenge "title:Chef" "description:<&color[#b09f71]>Reach Level 50" x:3 y:6
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Chef50].not> and <player.job[Chef].level> >= 50:
            - advancement id:Chef50 grant:<player>