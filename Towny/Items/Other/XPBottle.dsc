XPBottle_Command:
    type: command
    name: xpbottle
    description: Does something
    usage: /xpbottle
    aliases:
    - bottle
    - xpb
    permission: poleis.user.xpbottle
    script:
    - define arg <context.args.get[1].if_null[null]>
    - if <[arg]> == null:
        - narrate "<server.flag[ServerName]> <&7>» <&2>You have <player.calculate_xp.round_down> XP <&e>(Use /xpbottle <&lt>amount<&gt>)"
        - stop
    - if <[arg].is_integer.not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c><[arg]> is not a number!"
        - stop
    - if <[arg].is_integer>:
        - if <[arg]> > 20000:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You can't bottle this much XP! <&e>(Max: 20000)"
            - stop
        - if <[arg]> <= 0:
            - narrate "<server.flag[ServerName]> <&7>» <&c>Value must be over 0"
            - stop
        - if <player.calculate_xp.round_down> >= <[arg]>:
            - experience take <[arg]>
            - flag <player> XPBottle:<[arg]>
            - give XPBottleItem
            - flag <player> XPBottle:!
            - narrate "<&c>- <[arg]> XP"
        - else:
            - narrate "<server.flag[ServerName]> <&7>» <&c>You don't have enough XP!"

XPBottle_Item:
    type: item
    material: experience_bottle
    display name: <&a><&l>Experience Bottle <&7>(Throw)
    lore:
    - <&d>Value<&co> <&5><proc[XPBottle_Proc]> XP
    flags:
      XP: <proc[XPBottle_Proc]>
    mechanisms:
      custom_model_data: 1

XPBottle_Proc:
    type: procedure
    script:
    - determine <player.flag[XPBottle].if_null[0]>

XPBottle_Handler:
    type: world
    events:
        on player right clicks block with:XPBottleItem:
        - determine passively cancelled
        - stop if:<context.location.material.advanced_matches[vanilla_tagged:signs]>
        - experience give <context.item.flag[XP]>
        - narrate "<&a>+ <context.item.flag[XP]> XP"
        - take iteminhand