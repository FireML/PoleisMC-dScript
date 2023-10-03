FarmerHopper_Item:
    type: item
    debug: false
    material: farmland
    display name: <&d>Farmer Chunk
    lore:
    - <empty>
    - <&color[#87ceeb]>Right click a block while holding this
    - <&color[#87ceeb]>to obtain a Farmer Chunk Hopper
    enchantments:
    - unbreaking:10
    flags:
      PreventPlace: true
      permission: poleis.jobperk.farmer.3
    mechanisms:
      hides: enchants
    recipes:
        1:
            type: shaped
            input:
            - beetroot|diamond|beetroot
            - diamond|hopper|diamond
            - beetroot|diamond|beetroot

FarmerHopper_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:FarmerHopper_Item using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - execute as_server "uh admin give <player.name> farmerchunk 1"
        on player right clicks block with:FarmerHopper_Item using:off_hand:
        - determine cancelled