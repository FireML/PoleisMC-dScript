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
      armorpiece: Helmet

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
      armorpiece: Chestplate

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
      armorpiece: Leggings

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
      armorpiece: Boots

DeityArmor_Handler:
    type: world
    debug: false
    events:
        on player consumes item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - if <context.item.material.name> != potion && <context.item.script.name.if_null[]> != Chef_HungerApple_Item && <context.item.material.name> != pufferfish && <context.item.material.name> != spider_eye && <context.item.material.name> != rotten_flesh && <context.item.material.name> != raw_chicken:
            - adjust <player> saturation:<player.saturation.add[<player.saturation.mul[0.25].round_to_precision[0.5]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
            - adjust <player> food_level:<player.food_level.add[<player.food_level.mul[0.25].round_to_precision[1]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        on entity knocks back player:
        - determine <player.knockback.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        on entity damaged by player:
        - determine <player.attack_cooldown_percent.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        - determine <context.final_damage.mul[1.05]> if:<proc[HasFullArmorSet_Proc].context[<player>|Deity]>
        on player equips DeityHelmet_Item:
        - if <player.in_group[deity].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Helmet<&c>!"
          - take slot:head
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=head]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=head]>]>]
        on player unequips DeityHelmet_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        on player equips DeityChestplate_Item:
        - if <player.in_group[deity].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Chestplate<&c>!"
          - take slot:chest
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=chest]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=chest]>]>]
        on player unequips DeityChestplate_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        on player equips DeityLeggings_Item:
        - if <player.in_group[deity].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Leggings<&c>!"
          - take slot:legs
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:chest add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=legs]>]>]
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=legs]>]>]
        on player unequips DeityLeggings_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        on player equips DeityBoots_Item:
        - if <player.in_group[deity].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Boots<&c>!"
          - take slot:chest
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity]> && <player.has_flag[Deity_generic_luck].not> && <player.has_flag[Deity_generic_armor_toughness].not>:
          - flag <player> Deity_generic_armor_toughness
          - flag <player> Deity_generic_luck
          - inventory adjust slot:feet add_attribute_modifiers:[generic_luck=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=feet]>]>]
          - inventory adjust slot:feet add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=feet]>]>]
        on player unequips DeityBoots_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Deity].not>:
          - adjust <player> max_health:20
        on delta time secondly:
        - foreach <server.online_players> as:__player:
          - define warn false
          - foreach <player.equipment_map.keys> as:slot:
            - define armor <player.equipment_map.get[<[slot]>]>
            - if <[armor].flag[set].if_null[].equals[deity]> && <player.in_group[deity].not>:
              - take slot:<[slot]> quantity:1
              - give to:<player.inventory> <[armor]>
              - define warn true
          - if <[warn]>:
            - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Set<&c>!"