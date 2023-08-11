JobsQuests_Advancement:
    type: world
    debug: false
    events:
        on custom event id:JobsQuests:
        - advancement id:JobsQuests parent:QuestCategory hidden:false icon:WRITABLE_BOOK "title:<&a>Jobs Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:1
        on player join:
        - if <player.has_advancement[denizen:JobsQuests].not>:
            - advancement grant:<player> id:JobsQuests