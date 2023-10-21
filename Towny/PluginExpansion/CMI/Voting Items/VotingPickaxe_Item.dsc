VotingPickaxe_Item:
    type: item
    debug: false
    material: Diamond_Pickaxe
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Pickaxe
    lore:
    - <empty>
    - <&color[#FFA500]>A Pickaxe obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - efficiency:5
    - unbreaking:4
    allow in material recipes: false

VotingPickaxe_Handler:
    type: world
    debug: false
    events:
        on VotingPickaxe_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingPickaxe_Item:
            - determine AIR
