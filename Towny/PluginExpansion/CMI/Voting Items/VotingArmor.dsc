VotingHelmet_Item:
    type: item
    debug: false
    material: Chainmail_helmet
    enchantments:
    - aqua_affinity:1
    - protection:4
    - unbreaking:4
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Helmet
    lore:
    - <empty>
    - <&color[#ffd191]>Voting Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Increase damage dealt by 5%
    - <&color[#87ceeb]>Decrease damage taken by 5%
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Voting
      tier: None
      armorpiece: Voting_Helmet

VotingChestplate_Item:
    type: item
    debug: false
    material: Chainmail_Chestplate
    enchantments:
    - protection:4
    - unbreaking:4
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Chestplate
    lore:
    - <empty>
    - <&color[#ffd191]>Voting Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Increase damage dealt by 5%
    - <&color[#87ceeb]>Decrease damage taken by 5%
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Voting
      tier: None
      armorpiece: Voting_Chestplate

VotingElytra_Item:
    type: item
    debug: false
    material: Elytra
    enchantments:
    - unbreaking:4
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Elytra
    lore:
    - <empty>
    - <&color[#ffd191]>Voting Set - Elytra
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Increase damage dealt by 5%
    - <&color[#87ceeb]>Decrease damage taken by 5%
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Voting
      tier: None
      armorpiece: Voting_Elytra

VotingLeggings_Item:
    type: item
    debug: false
    material: Chainmail_Leggings
    enchantments:
    - protection:4
    - unbreaking:4
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Leggings
    lore:
    - <empty>
    - <&color[#ffd191]>Voting Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Increase damage dealt by 5%
    - <&color[#87ceeb]>Decrease damage taken by 5%
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Voting
      tier: None
      armorpiece: Voting_Leggings

VotingBoots_Item:
    type: item
    debug: false
    material: Chainmail_Boots
    enchantments:
    - protection:4
    - soul_speed:1
    - unbreaking:4
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Boots
    lore:
    - <empty>
    - <&color[#ffd191]>Voting Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Increase damage dealt by 5%
    - <&color[#87ceeb]>Decrease damage taken by 5%
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Voting
      tier: None
      armorpiece: Voting_Boots

VotingArmor_Handler:
    type: world
    debug: false
    events:
        on player damages entity:
        - determine <context.final_damage.mul[1.05]> if:<proc[HasFullArmorSet_Proc].context[<player>|Voting]>
        on entity damages player:
        - determine <context.final_damage.mul[0.95]> if:<proc[HasFullArmorSet_Proc].context[<player>|Voting]>
