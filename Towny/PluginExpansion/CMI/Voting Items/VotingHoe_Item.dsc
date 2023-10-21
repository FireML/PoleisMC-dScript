VotingHoe_Item:
    type: item
    debug: false
    material: Diamond_Hoe
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Hoe
    lore:
    - <empty>
    - <&color[#FFA500]>A Hoe obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - efficiency:5
    - fortune:3
    - unbreaking:4
    allow in material recipes: false

VotingHoe_Handler:
    type: world
    debug: false
    events:
        on VotingHoe_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingHoe_Item:
            - determine AIR
