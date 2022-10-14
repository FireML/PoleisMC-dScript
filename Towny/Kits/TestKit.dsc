TestKit:
    type: item
    material: shulker_box
    display name: <&6><&l>Test Kit
    lore:
    - <&e>Contains<&co>
    - <&e>1x <&b>Diamond
    - <&e>1x <&b>Netherite Ingot
    - <&e>1x <&b>Dirt
    - <&e>1x <&b>Repair Token
    - <empty>
    - <&a>Right Click to Claim
    flags:
        Contains: Diamond|Netherite_Ingot|Dirt|RepairToken
        NoPlace: true

GUI_TestKit:
    type: item
    material: shulker_box
    display name: <&6><&l>Test Kit
    lore:
    - <&e>Contains<&co>
    - <&e>1x <&b>Diamond
    - <&e>1x <&b>Netherite Ingot
    - <&e>1x <&b>Dirt
    - <&e>1x <&b>Repair Token
    flags:
        KitName: TestKit
        Permission: poleis.kit.test

TestKit_Handler:
    type: world
    events:
        on player right clicks block with:TestKit:
        - ratelimit <player> 1t
        - determine passively cancelled
        - take iteminhand
        - give <context.item.flag[Contains]>