RuleAcceptance_Command:
    type: command
    debug: false
    name: rules
    description: Does something
    usage: /rules [accept]
    tab completions:
      1: accept
    script:
    - stop if:<context.source_type.equals[player].not>
    - if <context.args.get[1].if_null[null]> == accept && <server.flag[rulesaccepted].if_null[<list>].contains[<player>].not>:
        - flag server rulesaccepted:->:<player>
        - narrate "<&a>Thank you for accepting the rules."
        - stop
    - narrate <&a>https://www.poleismc.com/rules.php

RuleAcceptance_Handler:
    type: world
    debug: false
    events:
        on command:
        - stop if:<context.source_type.equals[player].not>
        - stop if:<context.command.equals[rules]>
        - if <server.flag[rulesaccepted].if_null[<list>].contains[<player>].not>:
            - determine passively fulfilled
            - narrate "<&a>Please accept our rules first."
            - narrate "<&color[#87CEEB]>/rules<&a>, then <&color[#87CEEB]>/rules accept"
            - narrate "<&c>Getting around these restrictions will count as acceptance."
        after player join:
        - wait 11t
        - if <server.flag[rulesaccepted].if_null[<list>].contains[<player>].not>:
            - narrate "<&a>Please accept our rules."
            - narrate "<&color[#87CEEB]>/rules<&a>, then <&color[#87CEEB]>/rules accept"
            - narrate "<&c>Getting around these restrictions will count as acceptance."
