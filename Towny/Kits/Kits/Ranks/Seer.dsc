Seer_Kit:
    type: item
    debug: false
    material: light_blue_shulker_box
    display name: <&6><&l>Seer Kit
    contents:
    - command:"ecoarmor give {player} set:seer helmet"
    - command:"ecoarmor give {player} set:seer chestplate"
    - command:"ecoarmor give {player} set:seer leggings"
    - command:"ecoarmor give {player} set:seer boots"
    lore:
    - <&e>Rewarded upon reaching Seer Rank
    - <empty>
    - <&a>Left Click to Preview
    - <&a>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>