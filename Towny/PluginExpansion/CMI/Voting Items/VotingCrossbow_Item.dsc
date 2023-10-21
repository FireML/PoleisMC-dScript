VotingCrossbow_Item:
    type: item
    debug: false
    material: Crossbow
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Crossbow
    lore:
    - <empty>
    - <&color[#FFA500]>A Crossbow obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - multishot:1
    - piercing:4
    - quick_charge:3
    - unbreaking:4
    allow in material recipes: false

VotingCrossbow_Handler:
    type: world
    debug: false
    events:
        on VotingCrossbow_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingCrossbow_Item:
            - determine AIR
