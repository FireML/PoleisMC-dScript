Aristos50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Aristos50 icon:IRON_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 50" x:3 y:4
        on reload scripts:
        - advancement create id:Aristos50 icon:IRON_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 50" x:3 y:4
        on server resources reloaded:
        - advancement create id:Aristos50 icon:IRON_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 50" x:3 y:4
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Aristos50].not> and <player.job[Aristos].level> >= 50:
            - advancement id:Aristos50 grant:<player>