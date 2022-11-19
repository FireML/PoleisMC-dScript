#Slime Chunk Checker
#Created by Bushpeng and MiniMuleNZ
#Intended for Poleis use

Slime_Chunk:
    type: world
    debug: false
    events:
        on player right clicks block with:SLIME_BALL:
        - stop if:<player.has_permission[poleis.user.slimechunk].not>
        - stop if:<context.click_type.equals[RIGHT_CLICK_AIR]>
        - if <context.location.chunk.spawn_slimes>:
            - narrate "<&a>This is a slime chunk."
        - else:
            - narrate "<&c>This is not a slime chunk."

Slime_Chunk_Command:
    type: command
    debug: false
    name: slimechunk
    description: Check to see if this chunk is a slime chunk
    usage: /slimechunk
    permission: poleis.user.slimechunk
    script:
    - stop if:<context.source_type.equals[player].not>
    - if <player.location.chunk.spawn_slimes>:
        - narrate "<&a>This is a slime chunk."
    - else:
        - narrate "<&c>This is not a slime chunk."