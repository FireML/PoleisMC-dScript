TestKit:
    type: item
    material: shulker_box
    display name: <&6><&l>Test Kit
    lore:
    - <&e>Contains<&co>
    - <&e>1x <&b>Diamond
    - <empty>
    - <&a>Right Click to Claim

GUI_TestKit:
    type: item
    material: shulker_box
    display name: <&6><&l>Test Kit
    lore:
    - <&e>Contains<&co>
    - <&e>1x <&b>Diamond
    flags:
        KitName: TestKit
        permission: poleis.kit.test

TestKit_Handler:
    type: world
    events:
        on player right clicks block with:TestKit:
        - take iteminhand
        - give diamond