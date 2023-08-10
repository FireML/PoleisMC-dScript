Tekton25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Tekton25 icon:COPPER_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 25" x:2 y:12
        on reload scripts:
        - advancement id:Tekton25 icon:COPPER_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 25" x:2 y:12
        on server resources reloaded:
        - advancement id:Tekton25 icon:COPPER_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 25" x:2 y:12
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Tekton25].not> and <player.job[Tekton].level> >= 25:
            - advancement id:Tekton25 grant:<player>