Aristos25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Aristos25 icon:COPPER_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 25" x:2 y:4
        on reload scripts:
        - advancement create id:Aristos25 icon:COPPER_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 25" x:2 y:4
        on server resources reloaded:
        - advancement create id:Aristos25 icon:COPPER_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 25" x:2 y:4
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Aristos25].not> and <player.job[Aristos].level> >= 25:
            - advancement id:Aristos25 grant:<player>