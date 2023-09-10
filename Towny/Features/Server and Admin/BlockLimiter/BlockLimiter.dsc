BlockLimiter_Command:
    type: command
    debug: false
    name: blocklimiter
    description: Resets all block limits in your current chunk
    usage: /blocklimiter [reset|decrement|increment]
    tab completions:
        1: reset|decrement|increment
        2: hopper|item_frame|armor_stand|chest
    permission: poleis.admin.blocklimiter
    script:
    - stop if:<context.source_type.is[!=].than[player]>
    - choose <context.args.first.if_null[null]>:
        - case veryawesomeconfirmcommandnobodywillguess:
            - flag <player.location.chunk> limits:!
            - narrate "<&color[#87CEEB]>Reset block limits in this chunk"
        - case decrement:
            - define type <context.args.get[2].if_null[null]>
            - if <[type]> matches null|!item_frame|!hopper|!armor_stand|!chest:
                - narrate "<&c>Please specify a type (Hopper/Item_Frame/Armor_Stand/Chest))"
                - stop
            - else:
                - choose <[type]>:
                    - case hopper:
                        - if <context.location.chunk.flag[limits.hoppers].if_null[0]> > 0:
                            - flag <player.location.chunk> limits.hoppers:--
                            - narrate "<&color[#87CEEB]>Successfully decremented the number of Hoppers in this chunk"
                        - else:
                            - narrate "<&c>Cannot decrement Hopper count"
                    - case item_frame armor_stand:
                        - if <context.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > 0:
                            - flag <player.location.chunk> limits.itemframes-armorstands:--
                            - narrate "<&color[#87CEEB]>Successfully decremented the number of Item Frames / Armor Stands in this chunk"
                        - else:
                            - narrate "<&c>Cannot decrement Item Frame / Armor Stand count"
                    - case chest:
                        - if <context.location.chunk.flag[limits.containers].if_null[0]> > 0:
                            - flag <player.location.chunk> limits.containers:--
                            - narrate "<&color[#87CEEB]>Successfully decremented the number of Chests in this chunk"
                        - else:
                            - narrate "<&c>Cannot decrement Chest count"
        - case increment:
            - define type <context.args.get[2].if_null[null]>
            - if <[type]> matches null|!item_frame|!hopper|!armor_stand|!chest:
                - narrate "<&c>Please specify a type (Hopper/Item_Frame/Armor_Stand/Chest)"
                - stop
            - else:
                - choose <[type]>:
                    - case hopper:
                        - if <context.location.chunk.flag[limits.hoppers].if_null[0]> > <script[BlockLimiter_Handler].data_key[data.hoppers]>:
                            - flag <player.location.chunk> limits.hoppers:--
                            - narrate "<&color[#87CEEB]>Successfully incremented the number of Hoppers in this chunk"
                        - else:
                            - narrate "<&c>Cannot increment Hopper count"
                    - case item_frame armor_stand:
                        - if <context.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > <script[BlockLimiter_Handler].data_key[data.itemframes-armorstands]>:
                            - flag <player.location.chunk> limits.itemframes-armorstands:--
                            - narrate "<&color[#87CEEB]>Successfully incremented the number of Item Frames / Armor Stands in this chunk"
                        - else:
                            - narrate "<&c>Cannot increment Item Frame / Armor Stand count"
                    - case chest:
                        - if <context.location.chunk.flag[limits.containers].if_null[0]> > <script[BlockLimiter_Handler].data_key[data.containers]>:
                            - flag <player.location.chunk> limits.containers:--
                            - narrate "<&color[#87CEEB]>Successfully incremented the number of Chests in this chunk"
                        - else:
                            - narrate "<&c>Cannot increment Chest count"
        - case reset:
            - narrate "<&color[#87CEEB]>Are you sure you'd like to reset all block limits in your current chunk?"
            - narrate <element[<&a>Click here to confirm].on_click[/blocklimiter veryawesomeconfirmcommandnobodywillguess]>

BlockLimiter_Handler:
    type: world
    debug: false
    data:
        hoppers: 100
        containers: 500
        itemframes-armorstands: 200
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
        - if <context.hanging.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.itemframes-armorstands]>:
            - flag <context.hanging.location.chunk> limits.itemframes-armorstands:++
        - else:
            - determine cancelled
        on item_frame breaks:
        - if <context.hanging.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > 0:
            - flag <context.hanging.location.chunk> limits.itemframes-armorstands:--

        ## Armor Stands
        on armor_stand spawns:
        - if <context.reason> = DEFAULT:          
          - if <context.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> < <script[BlockLimiter_Handler].data_key[data.itemframes-armorstands]>:
            - flag <context.location.chunk> limits.itemframes-armorstands:++
          - else:
            - determine cancelled
        - else:
          - determine passively
        on armor_stand despawns:
        - if <context.entity.location.chunk.flag[limits.itemframes-armorstands].if_null[0]> > 0:
            - flag <context.entity.location.chunk> limits.itemframes-armorstands:--
