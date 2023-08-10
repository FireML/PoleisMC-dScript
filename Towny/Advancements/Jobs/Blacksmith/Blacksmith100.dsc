Blacksmith100_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Blacksmith100 icon:DIAMOND_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 100" x:5 y:5
        on reload scripts:
        - advancement id:Blacksmith100 icon:DIAMOND_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 100" x:5 y:5
        on server resources reloaded:
        - advancement id:Blacksmith100 icon:DIAMOND_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 100" x:5 y:5
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Blacksmith100].not> and <player.job[Blacksmith].level> >= 100:
            - advancement id:Blacksmith100 grant:<player>