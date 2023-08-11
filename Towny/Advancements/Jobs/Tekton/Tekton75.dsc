Tekton75_Advancement:
    type: world
    debug: false
    events:
        on custom event id:TektonLoad75:
        - advancement id:Tekton75 icon:GOLD_BLOCK parent:TektonTree hidden:false frame:challenge "title:Tekton" "description:<&color[#7d643b]>Reach Level 75" x:4 y:12
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Tekton75].not> and <player.job[Tekton].level> >= 75:
            - advancement id:Tekton75 grant:<player>