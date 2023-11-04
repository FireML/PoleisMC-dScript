God_Apple_Item:
    type: item
    debug: false
    material: enchanted_golden_apple
    display name: <&d>Enchanted Golden Apple
    lore:
    - <empty>
    - <&d>Crafted to perfection.
    - <empty>
    enchantments:
    - unbreaking:1
    flags:
      PreventPlace: true
      permission: poleis.jobperk.Tekton.0
    mechanisms:
      hides:
      - ENCHANTS
    recipes:
        1:
            type: shaped
            input:
            - CopperBlockBundle_Item|Consolidated_SmoothStone_Block_Item|CopperBlockBundle_Item
            - EchoShardBundle_Item|Apple|EchoShardBundle_Item
            - CopperBlockBundle_Item|Beacon|CopperBlockBundle_Item
        2:
            type: shaped
            input:
            - CopperBlockBundle_Item|Consolidated_SmoothStone_Block_Item|CopperBlockBundle_Item
            - EchoShardBundle_Item|Chef_HungerApple_Item|EchoShardBundle_Item
            - CopperBlockBundle_Item|Beacon|CopperBlockBundle_Item

God_Apple_Item_Eating:
    type: world
    debug: false
    events:
      on player consumes God_Apple_Item:
        - if <player.has_permission[poleis.jobperk.Tekton.0].not>:
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#69522c]>Tekton <&c>to eat this!"
        - determine cancelled if:<player.has_permission[poleis.jobperk.Tekton.0].not>

Consolidated_SmoothStone_Block_Item:
    type: item
    debug: false
    material: player_head
    mechanisms:
        skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDMwNjdhOTMzM2VjMjE5ODc2ZTY1ZmM3MWQzNWU2NmVhNWVmNDBjMzYzN2NmNTA4YzhkNGQ2ODgwYzhlMDQzNyJ9fX0=
    display name: <&color[#C0C0C0]>Consolidated Smooth Stone Block
    lore:
    - <empty>
    - <&color[#BCC6CC]>A placeless block of
    - <&color[#BCC6CC]>Consolidated smooth stone.
    - <empty>
    - <&color[#BCC6CC]>Used in the enchanted
    - <&color[#BCC6CC]>golden apple recipe.
    - <empty>
    flags:
      PreventPlace: true
    recipes:
        1:
            type: shapeless
            input: CompressedSmoothStone_Item|CompressedSmoothStone_Item|CompressedSmoothStone_Item|CompressedSmoothStone_Item
