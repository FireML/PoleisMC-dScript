## Used for /rtp and /wild in the Kingdoms Worlds.
ResourceReminder_Command:
    type: command
    debug: false
    name: resourcereminder
    description: Reminds Players about the Resource Reset
    usage: /resourcereminder [player]
    permission: poleis.console.resourcereminder
    script:
    - if <context.source_type> != server:
        - narrate "<&c>This command can only be executed by console!"
        - stop
    - define target <server.match_player[<context.args.first>]>
    - if <[target].exists.not>:
        - narrate "<&c>Invalid Target"
        - stop
    - if <[target].has_flag[resourceReminder.cooldown].not> && <[target].has_flag[resourceReminder.disabled].not> && <proc[resourcereminder_worldcheck].context[<[target]>]>:
        - narrate "<&7>Please use <&a>/resource <&7>to collect resources. This world is <&a>only <&7>for building your Settlement! Check which world you're in by <&a>pressing tab<&7>! Have fun!" targets:<[target]>
        - narrate "<&7>You can disable this message with <&a>/togglereminder" targets:<[target]>
        - flag <[target]> resourceReminder.cooldown expire:1h

ResourceReminder_WorldCheck:
    type: procedure
    debug: false
    definitions: target
    script:
    - stop if:<[target].exists.not>
    - define world <[target].world.name>
    - if <[world]> == Kingdoms || <[world]> == Kingdoms_nether || <[world]> == Kingdoms_the_end:
        - determine true
    - determine false

ToggleReminder_Command:
    type: command
    name: togglereminder
    description: Toggles the Resource Reminder
    usage: /togglereminder
    script:
    - if <player.has_flag[resourceReminder.disabled]>:
        - flag <player> resourceReminder.disabled:!
        - narrate "<&a>Enabled the Resource World Reminder "
    - else:
        - flag <player> resourceReminder.disabled
        - narrate "<&c>Disabled the Resource World Reminder"