Tekton100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:TektonLoad100:
        - advancement id:Tekton100 icon:DIAMOND_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 100" x:5 y:12
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Tekton100].not> and <player.job[Tekton].level> >= 100:
            - advancement id:Tekton100 grant:<player>