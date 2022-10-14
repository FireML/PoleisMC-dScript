MoneyNoteCommand:
    type: command
    name: moneynote
    description: Does something
    usage: /moneynote [value]
    permission: poleis.user.moneynote
    script:
    - define arg <context.args.get[1].if_null[null]>
    - if <[arg]> == null:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must specify a value!"
        - stop
    - if <[arg].is_integer.not>:
        - narrate "<server.flag[ServerName]> <&7>» <&c><[arg]> is not a number!"
        - stop
    - if <[arg].is_integer>:
        - if <[arg]> < 0:
            - narrate "<&c>Value must be higher than 0!"
            - stop
        - else:
            - if <player.is_op.not>:
                - if <player.money> >= <[arg]>:
                    - money take quantity:<[arg]>
                - else:
                    - narrate "<&c>You don't have enough money!"
                    - stop
            - flag <player> MoneyVoucher:<[arg]>
            - give MoneyNoteItem
            - flag <player> MoneyVoucher:!
            - narrate "<&b>Money Note Created! <&e>Value<&co> $<[arg]>"

MoneyNoteItem:
    type: item
    material: paper
    display name: <&6><&l>Money Note
    mechanisms:
      hides:
      - ENCHANTS
    enchantments:
    - unbreaking:10
    lore:
    - <&d>Value<&co> <&5>$<player.flag[MoneyVoucher]>
    flags:
      MoneyContained: <player.flag[MoneyVoucher]>

MoneyVoucherEvents:
    type: world
    events:
        on player right clicks block with:MoneyNoteItem:
        - determine passively cancelled
        - stop if:<context.location.material.advanced_matches[vanilla_tagged:signs]>
        - execute as_server "cmi money add <player.name> <context.item.flag[MoneyContained]>"
        - take iteminhand