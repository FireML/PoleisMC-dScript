Voting_Axe_Item:
    type: item
    debug: false
    material: diamond_axe
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Axe
    lore:
    - <empty>
    - <&color[#FFA500]>An axe obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - unbreaking:4
    - fast_digging:5
    - sharpness:5
    allow in material recipes: false

Voting_Axe_Handler:
    type: world
    debug: false
    events:
        on Voting_Axe_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == Voting_Axe_Item:
            - determine AIR
