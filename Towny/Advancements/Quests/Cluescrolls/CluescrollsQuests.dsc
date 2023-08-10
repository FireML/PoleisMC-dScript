CluescrollsQuests_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:CluescrollsQuests parent:QuestCategory icon:LIGHT_BLUE_BANNER "title:<&a>Cluescrolls Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:-1
        on reload scripts:
        - advancement id:CluescrollsQuests parent:QuestCategory icon:LIGHT_BLUE_BANNER "title:<&a>Cluescrolls Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:-1
        on server resources reloaded:
        - advancement id:CluescrollsQuests parent:QuestCategory icon:LIGHT_BLUE_BANNER "title:<&a>Cluescrolls Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:-1
        on player join:
        - if <player.has_advancement[denizen:CluescrollsQuests].not>:
            - advancement grant:<player> id:CluescrollsQuests
        after server start:
        - reload