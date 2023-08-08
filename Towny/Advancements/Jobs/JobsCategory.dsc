Jobs_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement id:Jobs icon:IRON_HOE parent:PoleisMC "title:<&a>Jobs" "description:<&b>Goals for Jobs!" hidden:false toast:false announce:false frame:challenge x:-9 y:0
        on reload scripts:
        - advancement id:Jobs icon:IRON_HOE parent:PoleisMC "title:<&a>Jobs" "description:<&b>Goals for Jobs!" hidden:false toast:false announce:false frame:challenge x:-9 y:0
        on server resources reloaded:
        - advancement id:Jobs icon:IRON_HOE parent:PoleisMC "title:<&a>Jobs" "description:<&b>Goals for Jobs!" hidden:false toast:false announce:false frame:challenge x:-9 y:0
        on player join:
        - if <player.has_advancement[denizen:jobs].not>:
            - advancement grant:<player> id:Jobs