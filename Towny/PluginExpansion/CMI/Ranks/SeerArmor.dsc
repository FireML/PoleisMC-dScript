SeerHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - aqua_affinity:1
    - blast_protection:3
    - fire_protection:3
    - projectile_protection:3
    - protection:3
    - respiration:2
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#32cd32]>
    display name: <&gradient[from=#32cd32;to=#7868ee]>Seer Helmet
    lore:
    - <empty>
    - <&color[#00b5f5]>Seer Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, and +2 to
    - <&color[#87ceeb]>max health and armor toughness.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Seer_Helmet

SeerChestplate_Item:
    type: item
    debug: false
    material: leather_Chestplate
    enchantments:
    - blast_protection:3
    - fire_protection:3
    - projectile_protection:3
    - protection:3
    - thorns:3
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#32cd32]>
    display name: <&gradient[from=#32cd32;to=#7868ee]>Seer Chestplate
    lore:
    - <empty>
    - <&color[#00b5f5]>Seer Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, and +2 to
    - <&color[#87ceeb]>max health and armor toughness.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Seer_Chestplate

SeerLeggings_Item:
    type: item
    debug: false
    material: leather_Leggings
    enchantments:
    - blast_protection:3
    - fire_protection:3
    - projectile_protection:3
    - protection:3
    - swift_sneak:2
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#32cd32]>
    display name: <&gradient[from=#32cd32;to=#7868ee]>Seer Leggings
    lore:
    - <empty>
    - <&color[#00b5f5]>Seer Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, and +2 to
    - <&color[#87ceeb]>max health and armor toughness.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Seer_Leggings

SeerBoots_Item:
    type: item
    debug: false
    material: leather_Boots
    enchantments:
    - blast_protection:3
    - fire_protection:3
    - projectile_protection:3
    - protection:3
    - soul_speed:3
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#32cd32]>
    display name: <&gradient[from=#32cd32;to=#7868ee]>Seer Boots
    lore:
    - <empty>
    - <&color[#00b5f5]>Seer Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, and +2 to
    - <&color[#87ceeb]>max health and armor toughness.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Seer_Boots

SeerArmor_Handler:
    type: world
    debug: false
    events:
        on player equips SeerHelmet_Item:
        - if <player.has_permission[prefix.60.{color}Seer].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Helmet<&c>!"
          - equip head:air
          - give to:<player.inventory> SeerHelmet_Item
        - adjust <player> max_health:22 if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        - definemap toughness if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
            generic_armor_toughness:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: head
        - inventory adjust slot:head add_attribute_modifiers:<[toughness]>
        on player equips SeerChestplate_Item:
        - if <player.has_permission[prefix.60.{color}Seer].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> SeerChestplate_Item
        - adjust <player> max_health:22 if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        - definemap toughness if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
            generic_armor_toughness:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: chest
        - inventory adjust slot:head add_attribute_modifiers:<[toughness]>
        on player equips SeerLeggings_Item:
        - if <player.has_permission[prefix.60.{color}Seer].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> SeerLeggings_Item
        - adjust <player> max_health:22 if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        - definemap toughness if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
            generic_armor_toughness:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: legs
        - inventory adjust slot:head add_attribute_modifiers:<[toughness]>
        on player equips SeerBoots_Item:
        - if <player.has_permission[prefix.60.{color}Seer].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> SeerBoots_Item
        - adjust <player> max_health:22 if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        - definemap toughness if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
            generic_armor_toughness:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: feet
        - inventory adjust slot:head add_attribute_modifiers:<[toughness]>
