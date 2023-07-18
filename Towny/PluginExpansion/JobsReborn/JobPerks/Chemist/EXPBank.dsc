Chemist_EXPBank_Command:
    type: command
    debug: false
    name: expbank
    description: Does something
    usage: /expbank
    aliases:
    - xpbank
    tab completions:
      1: check|withdraw|deposit
      2: <context.args.first.if_null[null].equals[withdraw].if_true[<&lb>amount<&rb>].if_false[<empty>]>
    permission: poleis.jobperk.chemist.1
    script:
    - choose <context.args.first.if_null[null]>:
        - case check:
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Banked EXP<&co> <&6><player.flag[bankexp.total].if_null[0]>"
            - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Non-Banked EXP<&co> <&6><player.calculate_xp.round_down>"
            - stop
        - case withdraw:
            - define withdraw <context.args.get[2].if_null[null]>
            - if <[withdraw].is_integer> && <player.flag[bankexp.total].if_null[0]> >= <[withdraw]>:
                - flag <player> bankexp.total:-:<[withdraw]>
                - experience give <[withdraw]>
                - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Withdrawn <[withdraw]> EXP from your bank."
                - stop
            - else:
                - narrate "<&color[#de5273]>Chemist <&7>» <&c>Invalid Amount Specified."
                - stop
        - case deposit:
            - define deposit <context.args.get[2].if_null[null]>
            - if <[deposit].is_integer> && <player.calculate_xp> >= <[deposit]>:
                - flag <player> bankexp.total:+:<[deposit]>
                - experience take <[deposit]>
                - narrate "<&color[#de5273]>Chemist <&7>» <&color[#87CEEB]>Deposited <[deposit]> EXP into your bank."
                - stop
            - else:
                - narrate "<&color[#de5273]>Chemist <&7>» <&c>Invalid Amount Specified."
                - stop
        - default:
            - if <player.has_flag[bankexp.enabled]>:
                - flag <player> bankexp.enabled:!
                - narrate "<&color[#de5273]>Chemist <&7>» <&c>Disabled EXP Bank"
            - else:
                - flag <player> bankexp.enabled
                - flag <player> bankexp.total:+:<player.calculate_xp>
                - experience set 0
                - narrate "<&color[#de5273]>Chemist <&7>» <&a>Enabled EXP Bank"

Chemist_EXPBank_Handler:
    type: world
    debug: false
    events:
        on player changes xp flagged:bankexp.enabled:
        - flag <player> bankexp.total:+:<context.amount.round_down>
        - determine 0