AgesanderTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:AgesanderLoad25:
        - advancement id:AgesanderTree parent:Jobs icon:GLOWSTONE title:Agesander "description:<&color[#f0551a]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:1
        - register advancement
        on player join:
        - if <player.has_advancement[denizen:Agesandertree].not>:
            - advancement grant:<player> id:AgesanderTree