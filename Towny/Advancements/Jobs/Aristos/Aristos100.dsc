Aristos100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AristosLoad100:
        - advancement create id:Aristos100 icon:DIAMOND_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 100" x:5 y:4
        on jobs player levels up Aristos:
        - if <player.has_advancement[denizen:Aristos100].not> && <context.job.level> >= 100:
            - advancement id:Aristos100 grant:<player>