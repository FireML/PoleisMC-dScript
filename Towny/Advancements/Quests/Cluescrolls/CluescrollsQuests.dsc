CluescrollsQuests_Advancement:
    type: world
    debug: false
    events:
        on custom event id:CluescrollQuests:
        - advancement id:CluescrollsQuests parent:QuestCategory hidden:false icon:LIGHT_BLUE_BANNER "title:<&a>Cluescrolls Quests" "description:<&b>Complete Quests!" frame:task toast:false announce:false x:1 y:-1
        on player join:
        - if <player.has_advancement[denizen:CluescrollsQuests].not>:
            - advancement grant:<player> id:CluescrollsQuests