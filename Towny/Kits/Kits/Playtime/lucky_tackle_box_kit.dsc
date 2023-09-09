lucky_tackle_box_kit:
    type: item
    debug: false
    material: blue_shulker_box
    display name: <&color[#95bbd8]><&l>Lucky Tackle Box

    contents:
    - enchanted_book[enchantments=mending=1]
    - raw_cod[quantity=64]
    - raw_salmon[quantity=32]
    - pufferfish[quantity=16]
    - tropical_fish[quantity=8]
    - dark_oak_boat[quantity=1]
    - fishing_rod[enchantments=<map[luck_of_the_sea=3;lure=3]>]
    lore:
    - <&d>Left Click to Preview
    - <&d>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>
