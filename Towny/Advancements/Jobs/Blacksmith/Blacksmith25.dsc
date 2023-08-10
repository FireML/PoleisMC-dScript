Blacksmith25_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Blacksmith25 icon:COPPER_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 25" x:2 y:5
        on reload scripts:
        - advancement id:Blacksmith25 icon:COPPER_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 25" x:2 y:5
        on server resources reloaded:
        - advancement id:Blacksmith25 icon:COPPER_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 25" x:2 y:5
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Blacksmith25].not> and <player.job[Blacksmith].level> >= 25:
            - advancement id:Blacksmith25 grant:<player>