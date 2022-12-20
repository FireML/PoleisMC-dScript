QuestMaster_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:QuestMaster icon:WRITABLE_BOOK "title:Quest Master" "description:<&a>Complete 1000 Job Quests" parent:PoleisMC x:1 y:1
        on reload scripts:
        - advancement create id:QuestMaster icon:WRITABLE_BOOK "title:Quest Master" "description:<&a>Complete 1000 Job Quests" parent:PoleisMC x:1 y:1
        on server resources reloaded:
        - advancement create id:QuestMaster icon:WRITABLE_BOOK "title:Quest Master" "description:<&a>Complete 1000 Job Quests" parent:PoleisMC x:1 y:1
        on custom event id:QuestAdd:
        - if <player.has_advancement[denizen:questmaster].not> && <player.flag[JobQuestsCompleted]> == 1000:
            - advancement grant:<player> id:QuestMaster