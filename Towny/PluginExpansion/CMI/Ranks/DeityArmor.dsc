DeityHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - aqua_affinity:1
    - blast_protection:4
    - fire_protection:4
    - projectile_protection:4
    - protection:4
    - respiration:3
    - thorns:3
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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <&color[#87ceeb]>4. 5% increased damage you deal & +2 to your luck.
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
    - protection:4
    - thorns:3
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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <&color[#87ceeb]>4. 5% increased damage you deal & +2 to your luck.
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
    - fire_protection:4
    - projectile_protection:4
    - protection:4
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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <&color[#87ceeb]>4. 5% increased damage you deal & +2 to your luck.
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
    - fire_protection:4
    - projectile_protection:4
    - protection:4
    - soul_speed:3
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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <&color[#87ceeb]>4. 5% increased damage you deal & +2 to your luck.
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
        on player consumes item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - if <context.item> != potion && <context.item.script.name> != Chef_HungerApple_Item && <context.item> != pufferfish && <context.item> != spider_eye && <context.item> != rotten_flesh && <context.item> != raw_chicken:
            - adjust <player> saturation:<player.saturation.add[<player.saturation.mul[0.25].round_to_precision[0.5]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
            - adjust <player> food_level:<player.food_level.add[<player.food_level.mul[0.25].round_to_precision[1]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        on entity knocks back player:
        - determine <player.knockback.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        on entity damaged by player:
        - determine <player.attack_cooldown_percent.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        - determine <context.final_damage.mul[1.05]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        on player equips DeityHelmet_Item:
        - if <player.has_permission[prefix.60.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Helmet<&c>!"
          - equip head:air
          - give to:<player.inventory> DeityHelmet_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
        on player unequips DeityHelmet_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.inventory.slot[chest]>:
          - take slot:chest
          - wait 1t
          - equip <player> chest:DeityChestplate_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.has_attribute[generic_luck]> && <player.has_attribute[generic_armor_toughness]>:
          - flag <player> Deity_generic_luck:!
          - flag <player> Deity_generic_armor_toughness:!
        on player equips DeityChestplate_Item:
        - if <player.has_permission[prefix.60.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> DeityChestplate_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
        on player unequips DeityChestplate_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.has_flag[Deity_generic_luck]> && <player.has_flag[Deity_generic_armor_toughness]>:
          - flag <player> Deity_generic_luck:!
          - flag <player> Deity_generic_armor_toughness:!
          - wait 3t
          - waituntil <player.inventory.contains_item[DeityChestplate_Item]> && <player.has_equipped[DeityChestplate_Item].not>
          - take item:DeityChestplate_Item
          - give to:<player.inventory> DeityChestplate_Item
        on player equips DeityLeggings_Item:
        - if <player.has_permission[prefix.60.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> DeityLeggings_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
        on player unequips DeityLeggings_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.inventory.slot[chest]>:
          - take slot:chest
          - wait 1t
          - equip <player> chest:DeityChestplate_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.has_attribute[generic_luck]> && <player.has_attribute[generic_armor_toughness]>:
          - flag <player> Deity_generic_luck:!
          - flag <player> Deity_generic_armor_toughness:!
        on player equips DeityBoots_Item:
        - if <player.has_permission[prefix.60.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> DeityBoots_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=2;slot=chest]>]>]
        on player unequips DeityBoots_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.inventory.slot[chest]>:
          - take slot:chest
          - wait 1t
          - equip <player> chest:DeityChestplate_Item
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not> && <player.has_attribute[generic_luck]> && <player.has_attribute[generic_armor_toughness]>:
          - flag <player> Deity_generic_luck:!
          - flag <player> Deity_generic_armor_toughness:!
