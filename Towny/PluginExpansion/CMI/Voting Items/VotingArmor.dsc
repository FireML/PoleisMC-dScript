VotingHelmet_Item:
    type: item
    debug: false
    material: Chainmail_helmet
    enchantments:
    - aqua_affinity
    - protection:4
    - unbreaking:4
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Helmet
    lore:
    - <empty>
    - <&color[#ffd191]>The voting helmet for the set.
    - <&color[#ffd191]>Requires a full set to be worn.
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
    - <&color[#ffd191]>The voting Chestplate for the set.
    - <&color[#ffd191]>Requires a full set to be worn.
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
    - <&color[#ffd191]>The voting Elytra for the set.
    - <&color[#ffd191]>Requires a full set to be worn.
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
    - <&color[#ffd191]>The voting Leggings for the set.
    - <&color[#ffd191]>Requires a full set to be worn.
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
    - <&color[#ffd191]>The voting Boots for the set.
    - <&color[#ffd191]>Requires a full set to be worn.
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
        - determine passively cancelled if:<proc[HasFullArmorSet_Proc].context[<player>|Voting]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Voting]>:
          - adjust <player> damage:1.05
        on entity damages player:
        - determine passively cancelled if:<proc[HasFullArmorSet_Proc].context[<player>|Voting]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Voting]>:
          - adjust <player> damage:0.95
