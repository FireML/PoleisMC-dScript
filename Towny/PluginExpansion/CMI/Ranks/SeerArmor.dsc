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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Helmet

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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Chestplate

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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Leggings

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
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <&color[#87ceeb]>3. +2 to max health & +2 to armor toughness (chestplate).
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.60.{color}Seer
      PreventAnvil: true
      PreventEnchant: true
      set: Seer
      tier: None
      armorpiece: Boots

SeerArmor_Handler:
    type: world
    debug: false
    events:
        on player consumes item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
          - if <context.item.material.name> != potion && <context.item.script.name.if_null[]> != Chef_HungerApple_Item && <context.item.material.name> != pufferfish && <context.item.material.name> != spider_eye && <context.item.material.name> != rotten_flesh && <context.item.material.name> != raw_chicken:
            - adjust <player> saturation:<player.saturation.add[<player.saturation.mul[0.25].round_to_precision[0.5]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
            - adjust <player> food_level:<player.food_level.add[<player.food_level.mul[0.25].round_to_precision[1]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        on entity knocks back player:
        - determine <player.knockback.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        on entity damaged by player:
        - determine <player.attack_cooldown_percent.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Seer]>
        on player equips SeerHelmet_Item:
        - if <player.in_group[seer].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Helmet<&c>!"
          - take slot:head
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]> && <player.has_flag[seer_generic_armor_toughness].not>:
          - flag <player> seer_generic_armor_toughness
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=head]>]>]
        on player unequips SeerHelmet_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer].not>:
          - adjust <player> max_health:20
        on player equips SeerChestplate_Item:
        - if <player.in_group[seer].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Chestplate<&c>!"
          - take slot:chest
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]> && <player.has_flag[seer_generic_armor_toughness].not>:
          - flag <player> seer_generic_armor_toughness
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=chest]>]>]
        on player unequips SeerChestplate_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer].not>:
          - adjust <player> max_health:20
        on player equips SeerLeggings_Item:
        - if <player.in_group[seer].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Leggings<&c>!"
          - take slot:legs
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]> && <player.has_flag[seer_generic_armor_toughness].not>:
          - flag <player> seer_generic_armor_toughness
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=legs]>]>]
        on player unequips SeerLeggings_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer].not>:
          - adjust <player> max_health:20
        on player equips SeerBoots_Item:
        - if <player.in_group[seer].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Boots<&c>!"
          - take slot:feet
          - give to:<player.inventory> <[Armor]>
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]>:
          - adjust <player> max_health:22
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer]> && <player.has_flag[seer_generic_armor_toughness].not>:
          - flag <player> seer_generic_armor_toughness
          - inventory adjust slot:chest add_attribute_modifiers:[generic_armor_toughness=<list[<map[operation=ADD_NUMBER;amount=0.5;slot=feet]>]>]
        on player unequips SeerBoots_Item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Seer].not>:
          - adjust <player> max_health:20
        on delta time secondly:
        - foreach <server.online_players> as:__player:
          - define warn false
          - foreach <player.equipment_map.keys> as:slot:
            - define armor <player.equipment_map.get[<[slot]>]>
            - if <[armor].flag[set].if_null[].equals[seer]> && <player.in_group[seer].not>:
              - take slot:<[slot]> quantity:1
              - give to:<player.inventory> <[armor]>
              - define warn true
          - if <[warn]>:
            - narrate "<proc[servername]> <&c>You must be the <&color[#32cd32]>Seer <&c>rank to equip the <&gradient[from=#32cd32;to=#7868ee]>Seer Set<&c>!"