AristosTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:AristosTree parent:Jobs icon:BEEHIVE title:Aristos "description:<&color[#eba937]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:4
        on reload scripts:
        - advancement id:AristosTree parent:Jobs icon:BEEHIVE title:Aristos "description:<&color[#eba937]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:4
        on server resources reloaded:
        - advancement id:AristosTree parent:Jobs icon:BEEHIVE title:Aristos "description:<&color[#eba937]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:4
        on player join:
        - if <player.has_advancement[denizen:AristosTree].not>:
            - advancement grant:<player> id:AristosTree