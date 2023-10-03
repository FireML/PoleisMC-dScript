CheaperChunkHopper_Item:
    type: item
    debug: false
    material: gold_nugget
    display name: <&d>Cheaper Chunk
    lore:
    - <empty>
    - <&color[#87ceeb]>Right click a block while holding this
    - <&color[#87ceeb]>to obtain a Cheaper Chunk Hopper
    enchantments:
    - unbreaking:10
    flags:
      PreventPlace: true
      permission: poleis.jobperk.architect.0
    mechanisms:
      hides: enchants
    recipes:
        1:
            type: shaped
            input:
            - gold_ingot|gold_ingot|gold_ingot
            - gold_ingot|hopper|gold_ingot
            - gold_ingot|gold_ingot|gold_ingot

CheaperChunkHopper_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:CheaperChunkHopper_Item using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - execute as_server "uh admin give <player.name> cheaperchunk 1"
        on player right clicks block with:CheaperChunkHopper_Item using:off_hand:
        - determine cancelled