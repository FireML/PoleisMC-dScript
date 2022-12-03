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
        - if <[arg]> > 1000000:
            - narrate "<&c>Value must be 1,000,000 or less!"
            - stop
        - else:
            - if <player.is_op.not>:
                - if <player.money> >= <[arg]>:
                    - money take quantity:<[arg]>
                - else:
                    - narrate "<&c>You don't have enough money!"
                    - stop
            - flag <player> MoneyNote:<[arg]>
            - flag <player> MoneyNote_dUUID:<util.random.duuid>
            - give MoneyNoteItem
            - flag server MoneyNotes:->:<player.flag[MoneyNote_dUUID]>
            - flag server MoneyNoteCreators.<player.name>:++ expire:30m
            - flag <player> MoneyNote_dUUID:!
            - flag <player> MoneyNote:!
            - narrate "<&b>Money Note Created! <&e>Value<&co> $<[arg]>"

MoneyNoteItem:
    type: item
    material: paper
    display name: <&6><&l>Money Note
    mechanisms:
      hides:
      - ENCHANTS
      custom_model_data: 5
    enchantments:
    - unbreaking:10
    lore:
    - <&d>Value<&co> <&5>$<proc[MoneyNoteItem_Proc].context[value]>
    flags:
      MoneyContained: <proc[MoneyNoteItem_Proc].context[value]>
      dUUID: <proc[MoneyNoteItem_Proc].context[dUUID]>

MoneyNoteItem_Proc:
    type: procedure
    definitions: type
    script:
    - choose <[type]>:
        - case value:
            - determine <player.flag[MoneyNote].if_null[0]>
        - case dUUID:
            - determine <player.flag[MoneyNote_dUUID].if_null[<empty>]>
        - default:
            - determine <&c>Error

MoneyNoteEvents:
    type: world
    events:
        on player right clicks block with:MoneyNoteItem:
        - determine passively cancelled
        - stop if:<context.location.material.advanced_matches[vanilla_tagged:signs]>
        - if <server.flag[MoneyNotes].if_null[<list>].contains[<context.item.flag[dUUID]>].not>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>This Money Note is Invalid!<&nl>Contact an admin if you believe this is a mistake"
            - stop
        - execute as_server "cmi money add <player.name> <context.item.flag[MoneyContained]>"
        - flag server MoneyNotes:<-:<context.item.flag[dUUID]>
        - take iteminhand