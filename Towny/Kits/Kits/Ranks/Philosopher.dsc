Philosopher_Kit:
    type: item
    debug: false
    material: light_blue_shulker_box
    display name: <&6><&l>Philosopher Kit
    contents:
    - command:"ecoarmor give {player} set:philosopher helmet"
    - command:"ecoarmor give {player} set:philosopher chestplate"
    - command:"ecoarmor give {player} set:philosopher leggings"
    - command:"ecoarmor give {player} set:philosopher boots"
    lore:
    - <&e>Rewarded upon reaching Philosopher Rank
    - <empty>
    - <&a>Left Click to Preview
    - <&a>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>