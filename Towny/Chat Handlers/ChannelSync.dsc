ChannelSync_Handler:
    type: world
    debug: false
    events:
        after player quit:
        - if <bungee.server> == towny:
            - if <player.resident.exists.not>:
                - stop
            - define action <player.resident.chat_channels.contains[general].if_true[add].if_false[remove].if_null[]>
        - else:
            - define action <player.flag[chatDisabled].if_null[false].if_true[remove].if_false[add]>
        - bungeerun <bungee.list_servers> ChannelSync_Task def:<[action]>|<player>

ChannelSync_Task:
    type: task
    debug: false
    definitions: action|__player
    script:
    - if <bungee.server> == towny:
        - adjust <player.resident> <[action]>_channel:general
    - else:
        - flag <player> chatDisabled:<[action].equals[add].not>