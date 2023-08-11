1000JobQuests_Advancement:
    type: world
    debug: false
    events:
        on custom event id:1000JobQuests:
        - advancement id:1000JobQuests parent:JobsQuests hidden:false icon:COMPASS "title:<&a>χίλια Quests Later.." "description:<&b>1000 Jobs Quests Completed!" frame:challenge toast:true announce:true x:4 y:1
        on custom event id:QuestAdd:
        - if <player.has_advancement[denizen:1000JobQuests].not> && <player.flag[JobQuestsCompleted]> == 1000:
            - advancement grant:<player> id:1000JobQuests