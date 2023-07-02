XPBottle_Command:
    type: command
    debug: false
    name: xpbottle
    description: Does something
    usage: /xpbottle
    aliases:
    - expbottle
    - bottle
    - xpb
    - expb
    permission: poleis.user.xpbottle
    script:
    - define arg <context.args.get[1].if_null[null]>
    - if <[arg]> == null:
        - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>You have <player.calculate_xp.round_down> EXP <&e>(Use /<context.alias> <&lt>amount<&gt>)"
        - stop
    - if <[arg].is_integer.not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c><[arg]> is not a number!"
        - stop
    - if <[arg].is_integer>:
        - if <[arg]> > 20000:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You can't bottle this much EXP! <&e>(Max: 20000)"
            - stop
        - if <[arg]> <= 0:
            - narrate "<server.flag[ServerName]> <&7>» <&c>Value must be over 0"
            - stop
        - if <player.calculate_xp.round_down> >= <[arg]>:
            - experience take <[arg]>
            - flag <player> XPBottle:<[arg]>
            - give XPBottle_Item
            - flag <player> XPBottle:!
            - narrate "<&c>- <[arg]> XP"
        - else if <player.flag[bankexp.total].if_null[0]> >= <[arg]>:
            - flag <player> bankexp.total:-:<[arg]>
            - flag <player> XPBottle:<[arg]>
            - give XPBottle_Item
            - flag <player> XPBottle:!
            - narrate "<&c>- <[arg]> XP"
        - else:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You don't have enough EXP!"

XPBottle_Item:
    type: item
    debug: false
    material: experience_bottle
    display name: <&a><&l>Experience Bottle <&7>(Throw)
    lore:
    - <&d>Value<&co> <&5><player.flag[XPBottle].if_null[0]> XP
    flags:
      XP: <player.flag[XPBottle].if_null[0]>
    mechanisms:
      custom_model_data: 1

XPBottle_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:XPBottle_Item:
        - determine passively cancelled
        - stop if:<context.location.material.advanced_matches[vanilla_tagged:signs]>
        - experience give <context.item.flag[XP]>
        - narrate "<&a>+ <context.item.flag[XP]> XP"
        - take iteminhand