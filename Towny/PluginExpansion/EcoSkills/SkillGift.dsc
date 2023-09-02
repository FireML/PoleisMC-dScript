SkillGift_Handler:
    type: world
    events:
        on player join:
        - if <server.flag[skillgift].if_null[<list>].contains[<player>]>:
            - flag server skillgift:<-:<player>
            - foreach <list[agility|alchemy|archery|breeding|dredging|exploration|florist|forging|halieus|harvesting|hoplite|lumberjacking|metallurgy|peltast|physician|prospecting|sorcery]> as:skill:
                - execute as_server "ecoskills give <player.name> <[skill]> 10000"