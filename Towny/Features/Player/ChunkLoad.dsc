ChunkLoad_Data:
    type: data
    debug: false
    # Specify the worlds to disable flight in here.
    Disabled_Worlds:
    - Spawn
    - SpawnBuilds
    - Events

ChunkLoad_Command:
    type: command
    debug: false
    name: chunkload
    description: Keeps a single chunk loaded
    usage: /chunkload [remove]
    tab completions:
      1: remove
    permission: poleis.user.chunkload
    script:
    - if <context.args.get[1].if_null[null]> == remove:
        - if <player.has_flag[LoadedChunk].not>:
            - narrate "<proc[ServerName]> <&c>You do not have a loaded chunk"
            - stop
        - else:
            - define chunk <player.flag[LoadedChunk]>
            - adjust <[chunk]> force_loaded:false
            - flag server LoadedChunks:<-:<[chunk]>
            - flag <player> LoadedChunk:!
            - narrate "<proc[ServerName]> <&6><[chunk].x>,<[chunk].z>,<[chunk].world.name> <&color[#87CEEB]>will no longer stay loaded."
            - stop
    - else:
        - define chunk <player.location.chunk>
        - if <script[ChunkLoad_Data].data_key[Disabled_Worlds].contains[<[chunk].world.name>]>:
            - narrate "<proc[ServerName]> <&c>You cannot use this command in this world!"
            - stop
        - if <proc[isresidentofsettlement_proc].context[<player.location>|<player>].not>:
            - narrate "<proc[ServerName]> <&c>You cannot use this command here!"
            - stop
        - if <server.flag[LoadedChunks].if_null[<list>].contains[<[chunk]>]>:
            - narrate "<proc[ServerName]> <&c>This command has already been used on this chunk!"
            - stop
        - if <player.has_flag[LoadedChunk].not>:
            - flag <player> LoadedChunk:<[chunk]>
            - flag server LoadedChunks:->:<[chunk]>
            - adjust <[chunk]> force_loaded:true
            - narrate "<proc[ServerName]> <&6><[chunk].x>,<[chunk].z>,<[chunk].world.name> <&color[#87CEEB]>will now stay loaded while you are online"
            - stop
        - else:
            - adjust <player.flag[LoadedChunk]> force_loaded:false
            - flag server LoadedChunks:<-:<player.flag[LoadedChunk]>
            - flag <player> LoadedChunk:<[chunk]>
            - flag server LoadedChunks:->:<[chunk]>
            - adjust <[chunk]> force_loaded:true
            - narrate "<proc[ServerName]> <&6><[chunk].x>,<[chunk].z>,<[chunk].world.name> <&color[#87CEEB]>will now stay loaded while you are online."
            - stop

ChunkLoad_Handler:
    type: world
    debug: false
    events:
        after player joins flagged:loadedchunk:
        - adjust <player.flag[LoadedChunk]> force_loaded:true
        after player quits flagged:loadedchunk:
        - adjust <player.flag[LoadedChunk]> force_loaded:false
        on custom event id:serverShutdown:
        - adjust <server.flag[LoadedChunks]> force_loaded:false