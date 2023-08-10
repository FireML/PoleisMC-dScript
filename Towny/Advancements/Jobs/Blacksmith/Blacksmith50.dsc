Blacksmith50_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Blacksmith50 icon:IRON_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 50" x:3 y:5
        on reload scripts:
        - advancement id:Blacksmith50 icon:IRON_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 50" x:3 y:5
        on server resources reloaded:
        - advancement id:Blacksmith50 icon:IRON_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 50" x:3 y:5
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Blacksmith50].not> and <player.job[Blacksmith].level> >= 50:
            - advancement id:Blacksmith50 grant:<player>