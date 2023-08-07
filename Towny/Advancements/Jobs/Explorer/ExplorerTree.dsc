ExplorerTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:ExplorerTree icon:LEATHER_BOOTS title:<&color[#1e8005]>Explorer "description:<&b>Explorer Advancements" toast:false announce:false parent:Jobs x:1 y:1
        on reload scripts:
        - advancement create id:ExplorerTree icon:LEATHER_BOOTS title:<&color[#1e8005]>Explorer "description:<&b>Explorer Advancements" toast:false announce:false parent:Jobs x:1 y:1
        on server resources reloaded:
        - advancement create id:ExplorerTree icon:LEATHER_BOOTS title:<&color[#1e8005]>Explorer "description:<&b>Explorer Advancements" toast:false announce:false parent:Jobs x:1 y:1
        on player join:
        - if <player.has_advancement[denizen:Explorertree].not>:
            - advancement grant:<player> id:ExplorerTree