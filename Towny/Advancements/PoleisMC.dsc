PoleisMC_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:PoleisMC icon:DIAMOND_BLOCK "title:PoleisMC - Custom" "description:<&b>PoleisMC's Advancements" background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:-10 y:0
        on reload scripts:
        - advancement id:PoleisMC icon:DIAMOND_BLOCK "title:PoleisMC - Custom" "description:<&b>PoleisMC's Advancements" background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:-10 y:0
        on server resources reloaded:
        - advancement id:PoleisMC icon:DIAMOND_BLOCK "title:PoleisMC - Custom" "description:<&b>PoleisMC's Advancements" background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:-10 y:0
        on player join:
        - if <player.has_advancement[denizen:poleismc].not>:
            - advancement grant:<player> id:PoleisMC
        after server start:
        - reload