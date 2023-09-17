AutoSmelt_Command:
    type: command
    debug: false
    name: autosmelt
    description: Toggles EcoSkills Auto Smelt
    usage: /autosmelt
    script:
    - if <player.has_flag[NoAutoSmelt]>:
        - flag <player> NoAutoSmelt:!
        - narrate "<&color[#ff00ae]><&l>EcoSkills <&8>» <&f>Enabled Auto Smelt"
    - else:
        - flag <player> NoAutoSmelt
        - narrate "<&color[#ff00ae]><&l>EcoSkills <&8>» <&f>Disabled Auto Smelt"

AutoSmelt_Handler:
    type: world
    debug: false
    events:
        on block drops raw_* from breaking flagged:!NoAutoSmelt priority:-7152:
        - if <util.random_chance[<placeholder[ecoskills_metallurgy].player[<player>].mul[0.1]>]>:
            - determine passively cancelled
            - define drops <context.drop_entities.parse[item]>
            - define newdrops <list>
            - foreach <[drops]> as:drop:
                - define newdrops:->:<[drop].with[material=<[drop].material.name.after[raw_]>_ingot]>
            - foreach <[newdrops]> as:item:
                - if <player.has_flag[itempickup]> && <player.flag[InventoryFilter].if_null[<list>].contains[<[item].material.name>].not>:
                    - give <[item]> to:<player.inventory>
                - else:
                    - drop <[item]> <context.location>
