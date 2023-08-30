ChannelSync_Handler:
    type: world
    debug: false
    events:
        after player quit:
        - if <bungee.server> == towny:
            - define action <player.resident.chat_channels.contains[general].if_true[add].if_false[remove]>
        - else:
            - define action <player.has_flag[chatDisabled].if_true[remove].if_false[add]>
        - bungeerun <bungee.list_servers> ChannelSync_Task def:<[action]>|<player>

ChannelSync_Task:
    type: task
    debug: false
    definitions: action|__player
    script:
    - if <bungee.server> == towny:
        - adjust <player.resident> <[action]>_channel:general
    - else:
        - if <[action]> == add:
            - flag <player> chatDisabled:!
        - else:
            - flag <player> chatDisabled