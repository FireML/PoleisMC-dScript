test:
    type: item
    material: shulker_box
    display name: <&6><&l>Test Kit
    lore:
    - <&e>Contains<&co>
    - <&e>1x <&b>Diamond
    - <empty>
    - <&a>Right Click to Claim

testkitgui:
    type: item
    material: shulker_box
    display name: <&6><&l>Test Kit
    lore:
    - <&e>Contains<&co>
    - <&e>1x <&b>Diamond
    flags:
        kittype: test
        permission: poleis.kit.test

testkitclick:
    type: world
    events:
        on player right clicks block with:test:
        - take iteminhand
        - give diamond