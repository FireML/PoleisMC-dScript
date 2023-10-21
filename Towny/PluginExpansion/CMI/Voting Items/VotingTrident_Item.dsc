VotingTrident_Item:
    type: item
    debug: false
    material: Trident
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Trident
    lore:
    - <empty>
    - <&color[#FFA500]>A Trident obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - channeling:1
    - impaling:5
    - loyalty:5
    - unbreaking:4
    allow in material recipes: false

VotingTrident_Handler:
    type: world
    debug: false
    events:
        on VotingTrident_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingTrident_Item:
            - determine AIR
