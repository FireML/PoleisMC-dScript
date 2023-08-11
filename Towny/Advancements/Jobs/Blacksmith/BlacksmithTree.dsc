BlacksmithTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:BlacksmithLoadtree:
        - advancement id:BlacksmithTree parent:Jobs icon:FURNACE title:Blacksmith "description:<&color[#c4a602]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:5
        on player join:
        - if <player.has_advancement[denizen:BlacksmithTree].not>:
            - advancement grant:<player> id:BlacksmithTree