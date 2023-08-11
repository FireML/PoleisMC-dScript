Chunk_Command:
    type: command
    debug: false
    name: chunk
    description: Shows chunk info
    usage: /chunk
    permission: poleis.user.chunk
    script:
    - inventory open destination:Chunk_GUI

Chunk_GUI:
    type: inventory
    debug: false
    inventory: chest
    title: Chunk Limits
    gui: true
    slots:
    - [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane]
    - [white_stained_glass_pane] [Chunk_GUI_Containers] [] [Chest] [Trapped_Chest] [Ender_Chest] [Barrel] [] [white_stained_glass_pane]
    - [white_stained_glass_pane] [Chunk_GUI_Hoppers] [] [Hopper] [<item[Hopper].with[display=<&d>Chunk Hopper]>] [<item[Hopper].with[display=<&d>Cheaper Chunk]>] [<item[Hopper].with[display=<&d>Farmer Chunk]>] [] [white_stained_glass_pane]
    - [white_stained_glass_pane] [Chunk_GUI_ItemFrames-ArmorStands] [] [Item_Frame] [Armor_Stand] [] [] [] [white_stained_glass_pane]
    - [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [Chunk_GUI_Exit] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane] [white_stained_glass_pane]

Chunk_GUI_Containers:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvM2VmODBhYWFlZWY2ZjliMjg3ODg1OTgyMmQ4MWFjNzBiZDhjNzk2YjFkMTdjYzQxYjc5N2NiMmJjNjU1MWZlYiJ9fX0=
    display name: <&color[#87CEEB]>Containers
    lore:
    - <empty>
    - <&f><player.location.chunk.flag[limits.itemframes-armorstands].if_null[0]>/<script[BlockLimiter_Handler].data_key[data.itemframes-armorstands]>

Chunk_GUI_Hoppers:
    type: item
    debug: false
    material: hopper
    display name: <&color[#87CEEB]>Hoppers
    lore:
    - <empty>
    - <&f><player.location.chunk.flag[limits.itemframes-armorstands].if_null[0]>/<script[BlockLimiter_Handler].data_key[data.itemframes-armorstands]>

Chunk_GUI_ItemFrames-ArmorStands:
    type: item
    debug: false
    material: player_head
    mechanism:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTVkOWI2ZDQ3ZTk3MzYyZjljNGJiY2Y5ZTJhN2FiMzEyMzgzZGU2ZTYzNTQ5Y2YwNWUyY2UzYjEzYmMxMTMyMCJ9fX0=
    display name: <&color[#87CEEB]>Display Entities
    lore:
    - <empty>
    - <&f><player.location.chunk.flag[limits.itemframes-armorstands].if_null[0]>/<script[BlockLimiter_Handler].data_key[data.itemframes-armorstands]>

Chunk_GUI_Exit:
    type: item
    debug: false
    material: structure_void
    display name: Exit
    lore:
    - <empty>
    - Exit to the menu

Chunk_GUI_Handler:
    type: world
    debug: false
    events:
        on player clicks Chunk_GUI_Exit in Chunk_GUI:
        - execute as_player "menu"