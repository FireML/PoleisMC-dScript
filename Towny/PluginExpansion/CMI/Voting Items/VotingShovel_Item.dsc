VotingShovel_Item:
    type: item
    debug: false
    material: Diamond_Shovel
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Shovel
    lore:
    - <empty>
    - <&color[#FFA500]>A Shovel obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - efficiency:5
    - unbreaking:4
    allow in material recipes: false

VotingShovel_Handler:
    type: world
    debug: false
    events:
        on VotingShovel_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingShovel_Item:
            - determine AIR
