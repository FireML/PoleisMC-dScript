500JobQuests_Advancement:
    type: world
    debug: false
    events:
        on custom event id:500JobQuests:
        - advancement id:500JobQuests parent:JobsQuests hidden:false icon:MAP "title:<&a>πεντακόσια Completed" "description:<&b>500 Jobs Quests Completed!" frame:challenge toast:true announce:true x:3 y:1
        on custom event id:QuestAdd:
        - if <player.has_advancement[denizen:500JobQuests].not> && <player.flag[JobQuestsCompleted]> == 500:
            - advancement grant:<player> id:500JobQuests