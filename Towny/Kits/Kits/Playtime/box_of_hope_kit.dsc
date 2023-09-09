box_of_hope_kit:
    type: item
    debug: false
    material: light_blue_shulker_box
    display name: <&color[#b9f2ff]><&l>Diamonds are forever

    contents:
    - command:"customitem resettoken_item 1 {player}"
    - command:"customboost globalincome 15 10 {player} -s"
    - deepslate_diamond_ore[quantity=6]
    - deepslate_emerald_ore[quantity=6]
    - deepslate_coal_ore[quantity=6]
    - deepslate_copper_ore[quantity=6]
    - enchanted_book[enchantments=fortune=3]
    - enchanted_book[enchantments=silk_touch=1]
    lore:
    - <&d>Left Click to Preview
    - <&d>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>
