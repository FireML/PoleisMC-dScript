Farmer_SeedCompressor_Command:
    type: command
    debug: false
    name: seedcompressor
    description: Compresses Seeds into various items
    usage: /seedcompressor wheat/beetroot
    aliases:
    - compressor
    - compress
    tab completions:
      1: wheat|beetroot
    permission: poleis.jobperk.farmer.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Farmer Level 75.
    script:
    - define seedtype <context.args.first.if_null[null]>
    - if <[seedtype]> != wheat && <[seedtype]> != beetroot:
        - narrate "/<context.alias> wheat/beetroot" format:usage_format
        - stop
    - if <player.inventory.contains_item[<[seedtype]>_seeds].quantity[256]>:
        - take item:<[seedtype]>_seeds quantity:256 from:<player.inventory>
        - give farmer_seedcompressor_item to:<player.inventory>
        - narrate "<&color[#07ab80]>Farmer <&7>» <&color[#87CEEB]>Seed Compression Successful"
        - stop
    - else:
        - narrate "<&c>You need 256 <material[<[seedtype]>].name> seeds to use this command."
        - stop

Farmer_SeedCompressor_Handler:
    type: world
    debug: false
    events:
        after script reload:
        - wait 1s
        - ~fileread path:configs/SeedCompressor.yml save:loot
        - flag server Jobs.seedcompressor:<entry[loot].data.utf8_decode.parse_yaml>
        after server start:
        - wait 1s
        - ~fileread path:configs/SeedCompressor.yml save:loot
        - flag server Jobs.seedcompressor:<entry[loot].data.utf8_decode.parse_yaml>
        on player right clicks block with:Farmer_SeedCompressor_Item using:hand:
        - determine passively cancelled
        - define yaml <server.flag[Jobs.seedcompressor]>
        - define number <util.random.int[1].to[100]>
        - foreach <[yaml].keys> as:item:
            - define min <[yaml].get[<[item]>].get[chancemin]>
            - define max <[yaml].get[<[item]>].get[chancemax]>
            - define range <util.list_numbers[from=<[min]>;to=<[max]>]>
            - if <[number]> matches <[range]>:
                - take iteminhand
                - if <[yaml].get[<[item]>].keys.contains[command]>:
                    - execute as_server <[yaml].get[<[item]>].get[command].replace[<&lb>player<&rb>].with[<player.name>]>
                - else:
                    - give to:<player.inventory> <[item]>

Farmer_SeedCompressor_Item:
    type: item
    debug: false
    material: player_head
    display name: <&a>Compressed Seeds
    lore:
    - <&a>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmI0OWEyY2I5MDczNzk5MzIwMWZlNzJhMWYxYWI3NWM1YzkzYzI4ZjA0N2Y2ODVmZmFkNWFiMjBjN2IwY2FmMCJ9fX0=