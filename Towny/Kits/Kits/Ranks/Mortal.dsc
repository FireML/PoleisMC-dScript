Mortal_Kit:
    type: item
    debug: false
    material: light_blue_shulker_box
    display name: <&6><&l>Mortal Kit
    contents:
    - Cooked_Beef[quantity=8]
    - Torch[quantity=8]
    - Stone_Pickaxe[quantity=1]
    - Stone_Axe[quantity=1]
    - Stone_Shovel[quantity=1]
    - FirstJoin_Book[quantity=1]
    - command:"ecoarmor give {player} set:mortal helmet"
    - command:"ecoarmor give {player} set:mortal chestplate"
    - command:"ecoarmor give {player} set:mortal leggings"
    - command:"ecoarmor give {player} set:mortal boots"
    lore:
    - <&e>Welcome to the Server!
    - <empty>
    - <&a>Left Click to Preview
    - <&a>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>

FirstJoin_Book:
    type: book
    debug: false
    title: <&9>Welcome!
    author: PoleisMC
    text:
    - <&color[#088f8f]><&l><&n>Welcome to Poleis<&r><p><&color[#009cc7]>Here is a little gift for you to help you get started.<p><&color[#009cc7]>We hope you will enjoy your time here, and please to let us know if there are any questions, comments, and/or concerns.<p><&color[#009cc7]>- Poleis Staff Team