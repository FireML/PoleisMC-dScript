AristosTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:AristosTree parent:Jobs icon:BEEHIVE title:<&b>Aristos "description:<&color[#eba937]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:4
        on reload scripts:
        - advancement id:AristosTree parent:Jobs icon:BEEHIVE title:<&b>Aristos "description:<&color[#eba937]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:4
        on server resources reloaded:
        - advancement id:AristosTree parent:Jobs icon:BEEHIVE title:<&b>Aristos "description:<&color[#eba937]>Job Advancements" hidden:false toast:false announce:false frame:goal x:-8 y:4
        on player join:
        - if <player.has_advancement[denizen:Aristostree].not>:
            - advancement grant:<player> id:AristosTree