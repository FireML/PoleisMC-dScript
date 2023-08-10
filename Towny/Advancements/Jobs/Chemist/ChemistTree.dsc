ChemistTree_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:ChemistTree parent:Jobs icon:BREWING_STAND title:Chemist "description:<&color[#de5273]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:7
        on reload scripts:
        - advancement id:ChemistTree parent:Jobs icon:BREWING_STAND title:Chemist "description:<&color[#de5273]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:7
        on server resources reloaded:
        - advancement id:ChemistTree parent:Jobs icon:BREWING_STAND title:Chemist "description:<&color[#de5273]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:7
        on player join:
        - if <player.has_advancement[denizen:Chemisttree].not>:
            - advancement grant:<player> id:ChemistTree