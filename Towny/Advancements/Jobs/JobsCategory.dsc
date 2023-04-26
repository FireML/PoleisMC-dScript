Jobs_Advancement:
    type: world
    debug: false
    events:
        on server prestart:
        - advancement create id:Jobs icon:DIAMOND_BLOCK "title:<&a>Jobs" "description:<&b>Jobs Advancements" toast:false announce:false
        on reload scripts:
        - advancement create id:Jobs icon:DIAMOND_BLOCK "title:<&a>Jobs" "description:<&b>Jobs Advancements" toast:false announce:false
        on server resources reloaded:
        - advancement create id:Jobs icon:DIAMOND_BLOCK "title:<&a>Jobs" "description:<&b>Jobs Advancements" toast:false announce:false
        on player join:
        - if <player.has_advancement[denizen:jobs].not>:
            - advancement grant:<player> id:Jobs