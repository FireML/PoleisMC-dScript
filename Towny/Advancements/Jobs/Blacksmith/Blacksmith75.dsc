Blacksmith75_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Blacksmith75 icon:GOLD_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 75" x:4 y:5
        on reload scripts:
        - advancement id:Blacksmith75 icon:GOLD_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 75" x:4 y:5
        on server resources reloaded:
        - advancement id:Blacksmith75 icon:GOLD_BLOCK parent:BlacksmithTree hidden:false frame:challenge "title:Blacksmith" "description:<&color[#c4a602]>Reach Level 75" x:4 y:5
        on jobs player levels up job:
        - if <player.has_advancement[denizen:Blacksmith75].not> and <player.job[Blacksmith].level> >= 75:
            - advancement id:Blacksmith75 grant:<player>