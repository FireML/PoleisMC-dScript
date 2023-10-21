VotingSword_Item:
    type: item
    debug: false
    material: Diamond_Sword
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Sword
    lore:
    - <empty>
    - <&color[#FFA500]>A Sword obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - looting:3
    - sharpness:5
    - unbreaking:4
    allow in material recipes: false

VotingSword_Handler:
    type: world
    debug: false
    events:
        on VotingSword_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingSword_Item:
            - determine AIR
