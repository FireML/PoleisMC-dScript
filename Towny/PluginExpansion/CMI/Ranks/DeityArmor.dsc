DeityHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - aqua_affinity:2
    - blast_protection:4
    - fire_protection:2
    - projectile_protection:4
    - protection:2
    - respiration:1
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#9932cc]>
    display name: <&gradient[from=#9932cc;to=#c30df7]>Deity Helmet
    lore:
    - <empty>
    - <&color[#ad27e2]>Deity Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, +2 to
    - <&color[#87ceeb]>max health and armor toughness, and
    - <&color[#87ceeb]>+2 luck and 5% increased damage.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.90.{color}Deity
      PreventAnvil: true
      PreventEnchant: true
      set: Deity
      tier: None
      armorpiece: Deity_Helmet

DeityChestplate_Item:
    type: item
    debug: false
    material: leather_Chestplate
    enchantments:
    - blast_protection:4
    - fire_protection:4
    - projectile_protection:4
    - protection:3
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#9932cc]>
    display name: <&gradient[from=#9932cc;to=#c30df7]>Deity Chestplate
    lore:
    - <empty>
    - <&color[#ad27e2]>Deity Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, +2 to
    - <&color[#87ceeb]>max health and armor toughness, and
    - <&color[#87ceeb]>+2 luck and 5% increased damage.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.90.{color}Deity
      PreventAnvil: true
      PreventEnchant: true
      set: Deity
      tier: None
      armorpiece: Deity_Chestplate

DeityLeggings_Item:
    type: item
    debug: false
    material: leather_Leggings
    enchantments:
    - blast_protection:4
    - fire_protection:2
    - projectile_protection:4
    - protection:3
    - swift_sneak:3
    - thorns:3
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#9932cc]>
    display name: <&gradient[from=#9932cc;to=#c30df7]>Deity Leggings
    lore:
    - <empty>
    - <&color[#ad27e2]>Deity Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, +2 to
    - <&color[#87ceeb]>max health and armor toughness, and
    - <&color[#87ceeb]>+2 luck and 5% increased damage.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.90.{color}Deity
      PreventAnvil: true
      PreventEnchant: true
      set: Deity
      tier: None
      armorpiece: Deity_Leggings

DeityBoots_Item:
    type: item
    debug: false
    material: leather_Boots
    enchantments:
    - blast_protection:4
    - depth_strider:3
    - fire_protection: 2
    - projectile_protection:4
    - protection:3
    - soul_speed:1
    - thorns:3
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#9932cc]>
    display name: <&gradient[from=#9932cc;to=#c30df7]>Deity Boots
    lore:
    - <empty>
    - <&color[#ad27e2]>Deity Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation, 10% increase to knockback
    - <&color[#87ceeb]>resistance and attack speed, +2 to
    - <&color[#87ceeb]>max health and armor toughness, and
    - <&color[#87ceeb]>+2 luck and 5% increased damage.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.90.{color}Deity
      PreventAnvil: true
      PreventEnchant: true
      set: Deity
      tier: None
      armorpiece: Deity_Boots

DeityArmor_Handler:
    type: world
    debug: false
    events:
        on player equips DeityHelmet_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Helmet<&c>!"
          - equip head:air
          - give to:<player.inventory> DeityHelmet_Item
        - definemap luck if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
            generic_luck:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: head
        - inventory adjust slot:head add_attribute_modifiers:<[attributes]>
        on player equips DeityChestplate_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> DeityChestplate_Item
        - definemap luck if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
            generic_luck:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: chest
        - inventory adjust slot:head add_attribute_modifiers:<[attributes]>
        on player equips DeityLeggings_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> DeityLeggings_Item
        - definemap luck if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
            generic_luck:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: legs
        - inventory adjust slot:head add_attribute_modifiers:<[attributes]>
        on player equips DeityBoots_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> DeityBoots_Item
        - definemap luck if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
            generic_luck:
                1:
                    operation: ADD_NUMBER
                    amount: 0.5
                    slot: feet
        - inventory adjust slot:head add_attribute_modifiers:<[attributes]>
        on player damages entity:
        - determine <context.final_damage.mul[1.05]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
