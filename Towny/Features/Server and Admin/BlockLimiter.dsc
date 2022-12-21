Chunk_Command:
    type: command
    debug: false
    name: chunk
    description: Shows chunk info
    usage: /chunk
    permission: poleis.user.chunk
    script:
    - narrate "<&color[#87CEEB]><&l><&m>-----<&6> Chunk Info <&color[#87CEEB]><&l><&m>-----"
    - narrate "<&color[#87CEEB]>Hoppers<&co> <&f><player.location.chunk.flag[limits.hoppers].if_null[0]>"
    - narrate "<&color[#87CEEB]>Item Frames<&co> <&f><player.location.chunk.flag[limits.itemframes].if_null[0]>"
    - narrate "<&color[#87CEEB]><&l><&m>-----<&6> Chunk Info <&color[#87CEEB]><&l><&m>-----"

BlockLimiter_Command:
    type: command
    debug: false
    name: blocklimiter
    description: Resets all block limits in your current chunk
    usage: /blocklimiter [reset|decrement|increment]
    permission: poleis.admin.blocklimiter
    script:
    - stop if:<context.source_type.is[!=].than[player]>
    - choose <context.args.first.if_null[null]>:
        - case confirm:
            - flag <player.location.chunk> limits:!
            - narrate "<&color[#87CEEB]>Reset block limits in this chunk"
        - case decrement:
            - define type <context.args.get[2].if_null[null]>
            - if <[type]> == null || <[type]> != hopper || <[type]> != item_frame:
                - narrate "<&c>Please specify a type (Hopper/Item_Frame)"
                - stop
            - else:
                - choose <[type]>:
                    - case hopper:
                        - flag <player.location.chunk> limits.hoppers:--
                        - narrate "<&color[#87CEEB]>Successfully decremented the number of Hoppers in this chunk"
                    - case item_frame:
                        - flag <player.location.chunk> limits.itemframes:--
                        - narrate "<&color[#87CEEB]>Successfully decremented the number of Item Frames in this chunk"
        - case increment:
            - define type <context.args.get[2].if_null[null]>
            - if <[type]> == null || <[type]> != hopper || <[type]> != item_frame:
                - narrate "<&c>Please specify a type (Hopper/Item_Frame)"
                - stop
            - else:
                - choose <[type]>:
                    - case hopper:
                        - flag <player.location.chunk> limits.hoppers:++
                        - narrate "<&color[#87CEEB]>Successfully incremented the number of Hoppers in this chunk"
                    - case item_frame:
                        - flag <player.location.chunk> limits.itemframes:++
                        - narrate "<&color[#87CEEB]>Successfully incremented the number of Item Frames in this chunk"
        - case reset:
            - narrate "<&color[#87CEEB]>Are you sure you'd like to reset all block limits in your current chunk?"
            - narrate <element[<&a>Click here to confirm].on_click[/blocklimiter confirm]>

BlockLimiter_Handler:
    type: world
    debug: false
    events:
        ## Hoppers
        on player places hopper:
        - if <context.location.chunk.flag[limits.hoppers].if_null[0]> < 250:
            - flag <context.location.chunk> limits.hoppers:++
        - else:
            - narrate "<&c>The hopper limit in this chunk has been reached. (250)"
            - determine cancelled
        on player breaks hopper:
        - if <context.location.chunk.flag[limits.hoppers].if_null[0]> > 0:
            - flag <context.location.chunk> limits.hoppers:--
        ## Item Frames
        on player places hanging item:item_frame:
        - if <context.hanging.location.chunk.flag[limits.itemframes].if_null[0]> < 300:
            - flag <context.hanging.location.chunk> limits.itemframes:++
        - else:
            - narrate "<&c>The item frame limit in this chunk has been reached. (300)"
            - determine cancelled
        on item_frame breaks:
        - if <context.hanging.location.chunk.flag[limits.itemframes].if_null[0]> > 0:
            - flag <context.hanging.location.chunk> limits.itemframes:--