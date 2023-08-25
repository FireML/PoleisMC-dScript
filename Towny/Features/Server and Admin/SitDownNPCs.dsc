SitDownNPCs_Handler:
    type: world
    debug: false
    events:
        after delta time minutely every:30:
        - foreach <server.flag[SitDownNPCs].if_null[<list>]> as:__npc:
            - chunkload <npc.location.chunk> duration:2s if:<npc.location.chunk.is_loaded.not>
            - wait 5t
            - execute as_server "npc sel <npc.id>"
            - wait 5t
            - execute as_server "npc stand"
            - wait 5t
            - teleport <npc> <npc.location.up[1]>
            - wait 5t
            - execute as_server "npc sit"
        after script reload:
        - foreach <server.flag[SitDownNPCs].if_null[<list>]> as:__npc:
            - chunkload <npc.location.chunk> duration:2s if:<npc.location.chunk.is_loaded.not>
            - wait 5t
            - execute as_server "npc sel <npc.id>"
            - wait 5t
            - execute as_server "npc stand"
            - wait 5t
            - teleport <npc> <npc.location.up[1]>
            - wait 5t
            - execute as_server "npc sit"
        after server start:
        - foreach <server.flag[SitDownNPCs].if_null[<list>]> as:__npc:
            - chunkload <npc.location.chunk> duration:2s if:<npc.location.chunk.is_loaded.not>
            - wait 5t
            - execute as_server "npc sel <npc.id>"
            - wait 5t
            - execute as_server "npc stand"
            - wait 5t
            - teleport <npc> <npc.location.up[1]>
            - wait 5t
            - execute as_server "npc sit"