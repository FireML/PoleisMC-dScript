PoleisMC_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:PoleisMC icon:DIAMOND_BLOCK title:PoleisMC "description:<&b>PoleisMC's Custom Advancements" toast:false announce:false
        on reload scripts:
        - advancement create id:PoleisMC icon:DIAMOND_BLOCK title:PoleisMC "description:<&b>PoleisMC's Custom Advancements" toast:false announce:false
        on server resources reloaded:
        - advancement create id:PoleisMC icon:DIAMOND_BLOCK title:PoleisMC "description:<&b>PoleisMC's Custom Advancements" toast:false announce:false
        on player join:
        - if <player.has_advancement[denizen:poleismc].not>:
            - advancement grant:<player> id:PoleisMC