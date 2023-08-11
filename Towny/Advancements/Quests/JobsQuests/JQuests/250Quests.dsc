250JobQuests_Advancement:
    type: world
    debug: false
    events:
        on custom event id:250JobQuests:
        - advancement id:250JobQuests parent:JobsQuests hidden:false icon:PAPER "title:<&a>ἀλόη to start" "description:<&b>250 Jobs Quests Completed!" frame:challenge toast:true announce:true x:2 y:1
        on custom event id:QuestAdd:
        - if <player.has_advancement[denizen:250JobQuests].not> && <player.flag[JobQuestsCompleted]> == 250:
            - advancement grant:<player> id:250JobQuests