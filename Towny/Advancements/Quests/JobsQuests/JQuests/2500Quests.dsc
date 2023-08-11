2500JobQuests_Advancement:
    type: world
    debug: false
    events:
        on custom event id:2500JobQuests:
        - advancement id:2500JobQuests parent:JobsQuests hidden:false icon:RECOVERY_COMPASS "title:<&a>Dedicated Quester" "description:<&b>2500 Jobs Quests Completed!" frame:challenge toast:true announce:true x:5 y:1
        on custom event id:QuestAdd:
        - if <player.has_advancement[denizen:2500JobQuests].not> && <player.flag[JobQuestsCompleted]> == 2500:
            - advancement grant:<player> id:2500JobQuests