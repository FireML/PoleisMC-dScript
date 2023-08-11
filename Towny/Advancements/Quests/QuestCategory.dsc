QuestCategory_Advancement:
    type: world
    debug: false
    events:
        after server prestart:
        - wait 2t
        - customevent id:JobsQuests
        - customevent id:CluescrollQuests
        - wait 2t
        - customevent id:250JobQuests
        - customevent id:500JobQuests
        - customevent id:1000JobQuests
        - customevent id:2500JobQuests
        after reload scripts:
        - wait 2t
        - customevent id:JobsQuests
        - customevent id:CluescrollQuests
        - wait 2t
        - customevent id:250JobQuests
        - customevent id:500JobQuests
        - customevent id:1000JobQuests
        - customevent id:2500JobQuests
        after server resources reloaded:
        - wait 2t
        - customevent id:JobsQuests
        - customevent id:CluescrollQuests
        - wait 2t
        - customevent id:250JobQuests
        - customevent id:500JobQuests
        - customevent id:1000JobQuests
        - customevent id:2500JobQuests
        after server start:
        - reload scripts
        on server prestart:
        - advancement id:QuestCategory icon:GLOBE_BANNER_PATTERN "title:Quest Master" "description:<&b>Complete Quests for Advancements" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:0
        on reload scripts:
        - advancement id:QuestCategory icon:GLOBE_BANNER_PATTERN "title:Quest Master" "description:<&b>Complete Quests for Advancements" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:0
        on server resources reloaded:
        - advancement id:QuestCategory icon:GLOBE_BANNER_PATTERN "title:Quest Master" "description:<&b>Complete Quests for Advancements" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:0
        on player join:
        - if <player.has_advancement[denizen:QuestCategory].not>:
            - advancement grant:<player> id:QuestCategory