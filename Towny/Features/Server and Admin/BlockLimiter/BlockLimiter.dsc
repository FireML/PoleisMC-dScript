BlockLimiter_Command:
    type: command
    debug: false
    name: blocklimiter
    description: Resets all block limits in your current chunk
    usage: /blocklimiter [reset|decrement|increment]
    tab completions:
        1: reset|decrement|increment
        2: hoppers|display_entities|containers
    permission: poleis.admin.blocklimiter
    script:
    - stop if:<context.source_type.equals[player].not>
    - choose <context.args.first.if_null[null]>:
        - case decrement:
            - define type <context.args.get[2].if_null[null]>
            - choose <[type]>:
                - case hoppers:
                    - if <context.location.chunk.flag[limits.hoppers].if_null[0]> > 0:
                        - flag <player.location.chunk> limits.hoppers:--
                        - narrate "<&color[#87CEEB]>Successfully decremented the number of Hoppers in this chunk"
                    - else:
                        - narrate "<&c>Cannot decrement Hopper count"
                    - stop
                - case display_entities:
                    - if <context.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > 0:
                        - flag <player.location.chunk> limits.itemframes-armorstands:--
                        - narrate "<&color[#87CEEB]>Successfully decremented the number of Display Entities in this chunk"
                    - else:
                        - narrate "<&c>Cannot decrement Display Entity count"
                    - stop
                - case containers:
                    - if <context.location.chunk.flag[limits.containers].if_null[0]> > 0:
                        - flag <player.location.chunk> limits.containers:--
                        - narrate "<&color[#87CEEB]>Successfully decremented the number of Containers in this chunk"
                    - else:
                        - narrate "<&c>Cannot decrement Container count"
                    - stop
                - default:
                    - narrate "<&c>Please specify a type (Hoppers/Display_Entities/Containers)"
                    - stop
        - case increment:
            - define type <context.args.get[2].if_null[null]>
            - choose <[type]>:
                - case hoppers:
                    - if <context.location.chunk.flag[limits.hoppers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.hoppers]>:
                        - flag <player.location.chunk> limits.hoppers:++
                        - narrate "<&color[#87CEEB]>Successfully incremented the number of Hoppers in this chunk"
                    - else:
                        - narrate "<&c>Cannot increment Hopper count"
                    - stop
                - case display_entities:
                    - if <context.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.display_entities]>:
                        - flag <player.location.chunk> limits.itemframes-armorstands:++
                        - narrate "<&color[#87CEEB]>Successfully incremented the number of Display Entities in this chunk"
                    - else:
                        - narrate "<&c>Cannot increment Display Entity count"
                    - stop
                - case containers:
                    - if <context.location.chunk.flag[limits.containers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.containers]>:
                        - flag <player.location.chunk> limits.containers:++
                        - narrate "<&color[#87CEEB]>Successfully incremented the number of Containers in this chunk"
                    - else:
                        - narrate "<&c>Cannot increment Container count"
                    - stop
                - default:
                    - narrate "<&c>Please specify a type (Hoppers/Display_Entities/Containers)"
                    - stop
        - case reset:
            - define type <context.args.get[2].if_null[null]>
            - choose <[type]>:
                - case hoppers:
                    - if <player.flag[blocklimiter.reset].if_null[null]> != hoppers:
                        - flag <player> blocklimiter.reset:hoppers expire:5s
                        - narrate "<&c>Please type this command again to reset hoppers limit in this chunk."
                        - stop
                    - flag <player> blocklimiter.reset:!
                    - flag <player.location.chunk> limits.hoppers:!
                    - narrate "<&color[#87CEEB]>Reset the hoppers limit in this chunk"
                    - stop
                - case display_entities:
                    - if <player.flag[blocklimiter.reset].if_null[null]> != display_entities:
                        - flag <player> blocklimiter.reset:display_entities expire:5s
                        - narrate "<&c>Please type this command again to reset display_entities limit in this chunk."
                        - stop
                    - flag <player> blocklimiter.reset:!
                    - flag <player.location.chunk> limits.itemframes-armorstands:!
                    - narrate "<&color[#87CEEB]>Reset the display_entities limit in this chunk"
                    - stop
                - case containers:
                    - if <player.flag[blocklimiter.reset].if_null[null]> != containers:
                        - flag <player> blocklimiter.reset:containers expire:5s
                        - narrate "<&c>Please type this command again to reset containers limit in this chunk."
                        - stop
                    - flag <player> blocklimiter.reset:!
                    - flag <player.location.chunk> limits.containers:!
                    - narrate "<&color[#87CEEB]>Reset the containers limit in this chunk"
                    - stop
                - default:
                    - if <player.flag[blocklimiter.reset].if_null[null]> != all:
                        - flag <player> blocklimiter.reset:all expire:5s
                        - narrate "<&c>Please type this command again to reset all block limits in this chunk."
                        - stop
                    - flag <player> blocklimiter.reset:!
                    - flag <player.location.chunk> limits:!
                    - narrate "<&color[#87CEEB]>Reset all block limits in this chunk"
                    - stop
        - default:
            - narrate "<&color[#87ceeb]>Usage: <&c>/blocklimiter increment/decrement/reset [type]"

BlockLimiter_Handler:
    type: world
    debug: false
    data:
        hoppers: 100
        containers: 500
        display_entities: 200
    events:
        ## Hoppers
        on player places hopper:
        - if <context.location.chunk.flag[limits.hoppers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.hoppers]>:
            - flag <context.location.chunk> limits.hoppers:++
        - else:
            - narrate "<&c>The hopper limit in this chunk has been reached. (<script[BlockLimiter_Handler].data_key[data.hoppers]>)"
            - determine cancelled
        on player breaks hopper:
        - if <context.location.chunk.flag[limits.hoppers].if_null[0]> > 0:
            - flag <context.location.chunk> limits.hoppers:--
        on hopper destroyed by explosion:
        - if <context.block.chunk.flag[limits.hoppers].if_null[0]> > 0:
            - flag <context.block.chunk> limits.hoppers:--

        ## Containers
        on player places chest:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.containers]>:
            - flag <context.location.chunk> limits.containers:++
        - else:
            - narrate "<&c>The chest limit in this chunk has been reached. (<script[BlockLimiter_Handler].data_key[data.containers]>)"
            - determine cancelled
        on player breaks chest:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.location.chunk> limits.containers:--
        on chest destroyed by explosion:
        - if <context.block.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.block.chunk> limits.containers:--
        on player places trapped_chest:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.containers]>:
            - flag <context.location.chunk> limits.containers:++
        - else:
            - narrate "<&c>The chest limit in this chunk has been reached. (<script[BlockLimiter_Handler].data_key[data.containers]>)"
            - determine cancelled
        on player breaks trapped_chest:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.location.chunk> limits.containers:--
        on trapped_chest destroyed by explosion:
        - if <context.block.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.block.chunk> limits.containers:--
        on player places ender_chest:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.containers]>:
            - flag <context.location.chunk> limits.containers:++
        - else:
            - narrate "<&c>The chest limit in this chunk has been reached. (<script[BlockLimiter_Handler].data_key[data.containers]>)"
            - determine cancelled
        on player breaks ender_chest:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.location.chunk> limits.containers:--
        on ender_chest destroyed by explosion:
        - if <context.block.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.block.chunk> limits.containers:--
        on player places barrel:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.containers]>:
            - flag <context.location.chunk> limits.containers:++
        - else:
            - narrate "<&c>The chest limit in this chunk has been reached. (<script[BlockLimiter_Handler].data_key[data.containers]>)"
            - determine cancelled
        on player breaks barrel:
        - if <context.location.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.location.chunk> limits.containers:--
        on barrel destroyed by explosion:
        - if <context.block.chunk.flag[limits.containers].if_null[0]> > 0:
            - flag <context.block.chunk> limits.containers:--

        ## Item Frames
        on player places hanging item:item_frame:
        - if <context.hanging.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.display_entities]>:
            - flag <context.hanging.location.chunk> limits.itemframes-armorstands:++
        - else:
            - determine cancelled
        on item_frame breaks:
        - if <context.hanging.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > 0:
            - flag <context.hanging.location.chunk> limits.itemframes-armorstands:--

        ## Armor Stands
        on armor_stand spawns because DEFAULT:
        - if <context.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.display_entities]>:
          - flag <context.location.chunk> limits.itemframes-armorstands:++
        - else:
          - determine cancelled
        on armor_stand despawns cause:DEATH:
        - if <context.entity.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > 0:
            - flag <context.entity.location.chunk> limits.itemframes-armorstands:--
