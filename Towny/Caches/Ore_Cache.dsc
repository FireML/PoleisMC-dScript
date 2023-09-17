Ore_Cache:
    type: item
    debug: false
    material: jukebox
    display name: <&color[#E6E6FA]>Ore Cache
    lore:
    - <empty>
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      preventequip: true

Ore_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:Ore_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[Ore_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give <[reward]>

Ore_Cache_Items:
    type: data
    debug: false
    items:
    - coal
    - coal
    - coal
    - coal
    - copper_ingot
    - copper_ingot
    - copper_ingot
    - copper_ingot
    - iron_ingot
    - iron_ingot
    - iron_ingot
    - iron_ingot
    - gold_ingot
    - gold_ingot
    - gold_ingot
    - gold_ingot
    - lapis_lazuli
    - lapis_lazuli
    - lapis_lazuli
    - redstone
    - redstone
    - redstone
    - emerald
    - emerald
    - emerald
    - diamond
    - diamond
    - diamond
    - amethyst_shard
    - amethyst_shard
    - echo_shard
    - echo_shard
    - netherite_scrap