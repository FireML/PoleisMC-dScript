Tekton50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Tekton50 icon:IRON_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 50" x:3 y:12
        on reload scripts:
        - advancement id:Tekton50 icon:IRON_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 50" x:3 y:12
        on server resources reloaded:
        - advancement id:Tekton50 icon:IRON_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 50" x:3 y:12
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Tekton50].not> and <player.job[Tekton].level> >= 50:
            - advancement id:Tekton50 grant:<player>