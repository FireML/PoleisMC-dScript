JobsQuests_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:JobsQuests parent:QuestCategory icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:1
        on reload scripts:
        - advancement id:JobsQuests parent:QuestCategory icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:1
        on server resources reloaded:
        - advancement id:JobsQuests parent:QuestCategory icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:1
        on player join:
        - if <player.has_advancement[denizen:JobsQuests].not>:
            - advancement grant:<player> id:JobsQuests
        after server start:
        - reload