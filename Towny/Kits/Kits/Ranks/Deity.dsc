Deity_Kit:
    type: item
    debug: false
    material: light_blue_shulker_box
    display name: <&6><&l>Deity Kit
    contents:
    - command:"ecoarmor give {player} set:deity helmet"
    - command:"ecoarmor give {player} set:deity chestplate"
    - command:"ecoarmor give {player} set:deity leggings"
    - command:"ecoarmor give {player} set:deity boots"
    lore:
    - <&e>Rewarded upon reaching Deity Rank
    - <empty>
    - <&a>Left Click to Preview
    - <&a>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>