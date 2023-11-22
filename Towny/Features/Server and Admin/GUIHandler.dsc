GUI_Handler:
    type: world
    debug: false
    events:
        on player clicks item_flagged:gui in inventory:
        - stop if:<context.inventory.script.exists.not>
        - if <context.item.flag[gui]> == close:
            - inventory close
            - stop
        - define inv <inventory[<context.item.flag[gui]>]>
        - stop if:<[inv].exists.not>
        - inventory open destination:<[inv]>
        on player clicks item_flagged:command in inventory:
        - stop if:<context.inventory.script.exists.not>
        - execute as_server <context.item.flag[command].replace[{player}].with[<player.name>]>
        on player clicks item_flagged:playercommand in inventory:
        - stop if:<context.inventory.script.exists.not>
        - execute as_player <context.item.flag[command].replace[{player}].with[<player.name>]>
        on player clicks item_flagged:task in inventory:
        - stop if:<context.inventory.script.exists.not>
        - stop if:<script[<context.item.flag[task]>].exists.not>
        - inject <context.item.flag[task]>