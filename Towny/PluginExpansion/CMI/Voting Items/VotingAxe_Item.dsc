VotingAxe_Item:
    type: item
    debug: false
    material: diamond_axe
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Axe
    lore:
    - <empty>
    - <&color[#FFA500]>An Axe obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - unbreaking:4
    - fast_digging:5
    - sharpness:5
    allow in material recipes: false

VotingAxe_Handler:
    type: world
    debug: false
    events:
        on VotingAxe_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingAxe_Item:
            - determine AIR
