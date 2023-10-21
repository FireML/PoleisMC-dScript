VotingShield_Item:
    type: item
    debug: false
    material: Shield
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Shield
    lore:
    - <empty>
    - <&color[#FFA500]>A Shield obtained only
    - <&color[#FFA500]>from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - mending:1
    - unbreaking:4
    allow in material recipes: false

VotingShield_Handler:
    type: world
    debug: false
    events:
        on VotingShield_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingShield_Item:
            - determine AIR
