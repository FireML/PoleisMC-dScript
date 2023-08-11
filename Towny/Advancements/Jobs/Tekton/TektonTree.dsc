TektonTree_Advancement:
    type: world
    debug: false
    events:
        on custom event id:TektonLoadtree:
        - advancement id:TektonTree parent:Jobs icon:BIRCH_LOG title:Tekton "description:<&color[#7d643b]>Level Advancements" hidden:false toast:false announce:false frame:task x:1 y:12
        on player join:
        - if <player.has_advancement[denizen:TektonTree].not>:
            - advancement grant:<player> id:TektonTree