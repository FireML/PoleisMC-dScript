FirstJoin_Kit:
    type: item
    debug: false
    material: light_blue_shulker_box
    display name: <&6><&l>Welcome Kit
    contents:
    - Mortal_Set[quantity=1]
    - Cooked_Beef[quantity=8]
    - Torch[quantity=8]
    - Stone_Axe[quantity=1]
    - FirstJoin_Book[quantity=1]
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

Mortal_Set:
    type: item
    debug: false
    material: red_shulker_box
    display name: <&color[#8b0000]>M<&gradient[from=#8b0000;to=#ff6347]>ortal <&color[#ff6347]>Set
    lore:
    - <empty>
    - <&a>Contains the Mortal Armor Set
    - <&a>Right Click to Open

Mortal_Set_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:Mortal_Set using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - execute as_server "ecoarmor give <player.name> set:mortal helmet"
        - execute as_server "ecoarmor give <player.name> set:mortal chestplate"
        - execute as_server "ecoarmor give <player.name> set:mortal leggings"
        - execute as_server "ecoarmor give <player.name> set:mortal boots"
        on player right clicks block with:Mortal_Set using:off_hand:
        - determine cancelled