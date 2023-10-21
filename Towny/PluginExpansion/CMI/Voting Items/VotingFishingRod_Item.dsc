VotingFishingRod_Item:
    type: item
    debug: false
    material: Fishing_Rod
    display name: <&gradient[from=#FFA500;to=#ffffff]>Voting Fishing Rod
    lore:
    - <empty>
    - <&color[#FFA500]>A Fishing Rod obtained
    - <&color[#FFA500]>only from the vote shop.
    flags:
      PreventAnvil: true
      PreventEnchant: true
    enchantments:
    - luck_of_the_sea:3
    - lure:4
    - unbreaking:4
    allow in material recipes: false

VotingFishingRod_Handler:
    type: world
    debug: false
    events:
        on VotingFishingRod_Item enchanted:
        - determine cancelled
        on player prepares anvil craft item:
        - if <context.item.script.exists> && <context.item.script.name> == VotingFishingRod_Item:
            - determine AIR
