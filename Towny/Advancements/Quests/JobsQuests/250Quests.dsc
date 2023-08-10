250JobQuests_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:250JobQuests parent:QuestCategory icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>250 Completed!" frame:task toast:false announce:false x:1 y:1
        on reload scripts:
        - advancement id:250JobQuests parent:QuestCategory icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>250 Completed!" frame:task toast:false announce:false x:1 y:1
        on server resources reloaded:
        - advancement id:250JobQuests parent:QuestCategory icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>250 Completed!" frame:task toast:false announce:false x:1 y:1
        on player join:
        - if <player.has_advancement[denizen:250JobQuests].not>:
            - advancement grant:<player> id:250JobQuests
        after server start:
        - reload
        on custom event id:QuestAdd:
        - if <player.has_advancement[denizen:questmaster].not> && <player.flag[JobQuestsCompleted]> == 250:
            - advancement grant:<player> id:250JobQuests