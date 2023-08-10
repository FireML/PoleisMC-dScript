Quest_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:QuestCategory icon:GLOBE_BANNER_PATTERN "title:Quest Master" "description:<&b>Complete Quests for Advancements" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:0
        on reload scripts:
        - advancement id:QuestCategory icon:GLOBE_BANNER_PATTERN "title:Quest Master" "description:<&b>Complete Quests for Advancements" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:0
        on server resources reloaded:
        - advancement id:QuestCategory icon:GLOBE_BANNER_PATTERN "title:Quest Master" "description:<&b>Complete Quests for Advancements" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:0
        on player join:
        - if <player.has_advancement[denizen:QuestCategory].not>:
            - advancement grant:<player> id:QuestCategory
        after server start:
        - reload