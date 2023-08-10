Tekton100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Tekton100 icon:Diamond_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 100" x:5 y:12
        on reload scripts:
        - advancement id:Tekton100 icon:Diamond_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 100" x:5 y:12
        on server resources reloaded:
        - advancement id:Tekton100 icon:Diamond_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 100" x:5 y:12
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Tekton100].not> and <player.job[Tekton].level> >= 100:
            - advancement id:Tekton100 grant:<player>