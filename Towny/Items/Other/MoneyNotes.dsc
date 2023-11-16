MoneyNoteCommand:
    type: command
    debug: false
    name: moneynote
    description: Does something
    usage: /moneynote [value]
    permission: poleis.user.moneynote
    script:
    - define arg <context.args.get[1].if_null[null]>
    - if <[arg]> == null:
        - narrate "<proc[ServerName]> <&c>You must specify a value!"
        - stop
    - if <[arg].is_integer.not>:
        - narrate "<proc[ServerName]> <&c><[arg]> is not a number!"
        - stop
    - if <[arg]> < 17000:
        - narrate "<&c>Value must be higher than 17,000!"
        - stop
    - if <[arg]> > 1000000:
        - narrate "<&c>Value must be 1,000,000 or less!"
        - stop
    - if <player.is_op.not>:
        - if <player.money> >= <[arg]>:
            - money take quantity:<[arg]>
        - else:
            - narrate "<&c>You don't have enough money!"
            - stop
    - flag <player> MoneyNote:<[arg]>
    - give MoneyNoteItem
    - flag server MoneyNoteCreators.<player.uuid>:++
    - flag <player> MoneyNote:!
    - narrate "<&color[#87CEEB]>Money Note Created! <&e>Value<&co> ☧ <[arg]>"

MoneyNoteItem:
    type: item
    debug: false
    material: paper
    display name: <&6><&l>Money Note
    mechanisms:
      hides:
      - ENCHANTS
      custom_model_data: 105
    enchantments:
    - unbreaking:10
    lore:
    - <&d>Value<&co> <&5>☧ <player.flag[MoneyNote].if_null[0]>
    flags:
      MoneyContained: <player.flag[MoneyNote].if_null[0]>
      dUUID: <util.random.duuid>

MoneyNoteEvents:
    type: world
    debug: false
    events:
        on player right clicks block with:MoneyNoteItem:
        - determine passively cancelled
        - stop if:<context.location.exists.not>
        - stop if:<context.location.material.advanced_matches[vanilla_tagged:signs]>
        - if <server.flag[UsedNotes].if_null[<list>].contains[<context.item.flag[dUUID]>]>:
            - narrate "<proc[ServerName]> <&c>This Money Note is Invalid!<&nl>Contact an Archon if you believe this is a mistake"
            - stop
        - execute as_server "cmi money add <player.name> <context.item.flag[MoneyContained]>"
        - flag server UsedNotes:->:<context.item.flag[dUUID]>
        - take iteminhand