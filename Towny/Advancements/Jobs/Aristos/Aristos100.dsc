Aristos100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Aristos100 icon:Diamond_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 100" x:5 y:4
        on reload scripts:
        - advancement create id:Aristos100 icon:Diamond_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 100" x:5 y:4
        on server resources reloaded:
        - advancement create id:Aristos100 icon:Diamond_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 100" x:5 y:4
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Aristos100].not> and <player.job[Aristos].level> >= 100:
            - advancement id:Aristos100 grant:<player>