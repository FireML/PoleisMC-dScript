Blacksmith100_Advancement:
    type: world
    debug: false
    events:
        on custom event id:BlacksmithLoad100:
        - advancement id:Blacksmith100 icon:DIAMOND_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 100" x:5 y:5
        on jobs player levels up Blacksmith:
        - if <player.has_advancement[denizen:Blacksmith100].not> && <context.job.level> >= 100:
            - advancement id:Blacksmith100 grant:<player>