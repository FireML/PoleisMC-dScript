VotingShears_Item:
    type: item
    debug: false
    material: Shears
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Shears
    lore:
    - <empty>
    - <&color[#FFA500]>A set of Shears obtained
    - <&color[#FFA500]>only from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - unbreaking:4
    allow in material recipes: false

VotingShears_Handler:
    type: world
    debug: false
    events:
        on VotingShears_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingShears_Item:
            - determine AIR
