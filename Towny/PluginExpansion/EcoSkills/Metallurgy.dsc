EcoSkills_Metallurgy:
    type: world
    debug: false
    materials:
        iron_nugget: 1
        gold_nugget: 1
        iron_ingot: 2
        gold_ingot: 2
        copper_ingot: 2
        redstone: 2
        netherite_scrap: 3
        quartz: 2
        iron_block: 15
        gold_block: 15
        copper_block: 15
    events:
        on player takes item from furnace:
        - if <context.item.material.name> matches <script.data_key[materials].keys>:
            - define value <script.data_key[materials].get[<context.item.material.name>]>
            - if <[value].is_integer>:
                - define finalvalue <[value].mul[<context.item.quantity>]>
                - narrate "ecoskills give <player.name> metallurgy <[finalvalue]>"
                - execute as_server "ecoskills give <player.name> metallurgy <[finalvalue]>"