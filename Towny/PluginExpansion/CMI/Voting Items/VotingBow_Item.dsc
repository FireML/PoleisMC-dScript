VotingBow_Item:
    type: item
    debug: false
    material: Bow
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Bow
    lore:
    - <empty>
    - <&color[#FFA500]>A Bow obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - flame:1
    - infinity:1
    - power:5
    - unbreaking:4
    allow in material recipes: false

VotingBow_Handler:
    type: world
    debug: false
    events:
        on VotingBow_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingBow_Item:
            - determine AIR
