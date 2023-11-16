world_in_your_hands_kit:
    type: item
    debug: false
    material: blue_shulker_box
    display name: <&color[#006994]><&l>The World in your hands

    contents:
    - command:"customboost personalexp 15 10 {player} -s"
    - command:"customboost personalincome 15 10 {player} -s"
    - command:"cc give physical Uncommon_Crate 1 {player}"
    - dirt[quantity=64]
    - dirt[quantity=64]
    - dirt[quantity=64]
    - dirt[quantity=64]
    - dirt[quantity=64]
    - dirt[quantity=64]
    - dirt[quantity=64]
    - cobblestone[quantity=64]
    - cobblestone[quantity=64]
    - cobblestone[quantity=64]
    - cobblestone[quantity=64]
    - cobblestone[quantity=64]
    - cobblestone[quantity=64]
    - cobblestone[quantity=64]
    - cobbled_deepslate[quantity=64]
    - cobbled_deepslate[quantity=64]
    - cobbled_deepslate[quantity=64]
    - cobbled_deepslate[quantity=64]
    - cobbled_deepslate[quantity=64]
    - cobbled_deepslate[quantity=64]
    - cobbled_deepslate[quantity=64]
    lore:
    - <&d>Left Click to Preview
    - <&d>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>
