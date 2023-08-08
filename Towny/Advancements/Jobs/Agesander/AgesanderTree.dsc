AgesanderTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:AgesanderTree parent:Jobs icon:GLOWSTONE title:<&b>Agesander "description:<&color[#f0551a]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:1
        on reload scripts:
        - advancement id:AgesanderTree parent:Jobs icon:GLOWSTONE title:<&b>Agesander "description:<&color[#f0551a]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:1
        on server resources reloaded:
        - advancement id:AgesanderTree parent:Jobs icon:GLOWSTONE title:<&b>Agesander "description:<&color[#f0551a]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:1
        on player join:
        - if <player.has_advancement[denizen:Agesandertree].not>:
            - advancement grant:<player> id:AgesanderTree