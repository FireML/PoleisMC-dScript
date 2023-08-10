Jobs_Advancement:
    type: world
    debug: false
    events:
        after server prestart:
        - advancement id:Jobs icon:IRON_HOE "title:Jobs Reborn" "description:<&b>Custom Advancements - Level Challenges" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:7
        - foreach <jobs.parse[name]> as:job:
            - wait 1t
                - foreach <list[Tree|25|50|75|100]> as:level:
                    - wait 1t
                    - customevent id:<[job]>Load<[level]>
        after reload scripts:
        - advancement id:Jobs icon:IRON_HOE "title:Jobs Reborn" "description:<&b>Custom Advancements - Level Challenges" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:7
        - foreach <jobs.parse[name]> as:job:
            - wait 1t
                - foreach <list[Tree|25|50|75|100]> as:level:
                    - wait 1t
                    - customevent id:<[job]>Load<[level]>
        after server resources reloaded:
        - advancement id:Jobs icon:IRON_HOE "title:Jobs Reborn" "description:<&b>Custom Advancements - Level Challenges" hidden:false background:minecraft:textures/gui/advancements/backgrounds/adventure.png frame:goal toast:false announce:false x:0 y:7
        - foreach <jobs.parse[name]> as:job:
            - wait 1t
                - foreach <list[Tree|25|50|75|100]> as:level:
                    - wait 1t
                    - customevent id:<[job]>Load<[level]>
        on player join:
        - if <player.has_advancement[denizen:Jobs].not>:
            - advancement grant:<player> id:Jobs