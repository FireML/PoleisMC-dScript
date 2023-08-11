Aristos75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AristosLoad75:
        - advancement create id:Aristos75 icon:GOLD_BLOCK parent:AristosTree hidden:false frame:challenge "title:Aristos" "description:<&color[#eba937]>Reach Level 75" x:4 y:4
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Aristos75].not> and <player.job[Aristos].level> >= 75:
            - advancement id:Aristos75 grant:<player>