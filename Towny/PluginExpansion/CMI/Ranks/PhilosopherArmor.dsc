PhilosopherHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - aqua_affinity:1
    - blast_protection:2
    - fire_protection:2
    - projectile_protection:2
    - protection:2
    - respiration:2
    - thorns:1
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#ff8c00]>
    display name: <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Helmet
    lore:
    - <empty>
    - <&color[#ffb200]>Philosopher Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Helmet

PhilosopherChestplate_Item:
    type: item
    debug: false
    material: leather_Chestplate
    enchantments:
    - blast_protection:2
    - fire_protection:2
    - projectile_protection:2
    - protection:2
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#ff8c00]>
    display name: <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Chestplate
    lore:
    - <empty>
    - <&color[#ffb200]>Philosopher Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Chestplate

PhilosopherLeggings_Item:
    type: item
    debug: false
    material: leather_Leggings
    enchantments:
    - blast_protection:2
    - fire_protection:2
    - projectile_protection:2
    - protection:2
    - swift_sneak:1
    - thorns:1
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#ff8c00]>
    display name: <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Leggings
    lore:
    - <empty>
    - <&color[#ffb200]>Philosopher Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Leggings

PhilosopherBoots_Item:
    type: item
    debug: false
    material: leather_Boots
    enchantments:
    - blast_protection:2
    - fire_protection:2
    - projectile_protection:2
    - protection:2
    - soul_speed:2
    - thorns:2
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#ff8c00]>
    display name: <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Boots
    lore:
    - <empty>
    - <&color[#ffb200]>Philosopher Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. + sat foods provide ~25% more hunger & saturation.
    - <&color[#87ceeb]>2. 10% Increase to knockback resistance & attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Boots

PhilosopherArmor_Handler:
    type: world
    debug: false
    events:
        on player consumes item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>:
          - if <context.item.material.name> != potion && <context.item.script.name.if_null[]> != Chef_HungerApple_Item && <context.item.material.name> != pufferfish && <context.item.material.name> != spider_eye && <context.item.material.name> != rotten_flesh && <context.item.material.name> != raw_chicken:
            - adjust <player> saturation:<player.saturation.add[<player.saturation.mul[0.25].round_to_precision[0.5]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>
            - adjust <player> food_level:<player.food_level.add[<player.food_level.mul[0.25].round_to_precision[1]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>
        on player equips PhilosopherHelmet_Item:
        - if <player.in_group[philosopher].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Helmet<&c>!"
          - take slot:head
          - give to:<player.inventory> <[Armor]>
        on player equips PhilosopherChestplate_Item:
        - if <player.in_group[philosopher].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Chestplate<&c>!"
          - take slot:chest
          - give to:<player.inventory> <[Armor]>
        on player equips PhilosopherLeggings_Item:
        - if <player.in_group[philosopher].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Leggings<&c>!"
          - take slot:legs
          - give to:<player.inventory> <[Armor]>
        on player equips PhilosopherBoots_Item:
        - if <player.in_group[philosopher].not>:
          - define Armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Boots<&c>!"
          - take slot:feet
          - give to:<player.inventory> <[Armor]>
        on entity knocks back player:
        - determine <player.knockback.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>
        on entity damaged by player:
        - determine <player.attack_cooldown_percent.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>
        on delta time secondly:
        - foreach <server.online_players> as:__player:
          - define warn false
          - foreach <player.equipment_map.keys> as:slot:
            - define armor <player.equipment_map.get[<[slot]>]>
            - if <[armor].flag[set].if_null[].equals[philosopher]> && <player.in_group[philosopher].not>:
              - take slot:<[slot]> quantity:1
              - give to:<player.inventory> <[armor]>
              - define warn true
          - if <[warn]>:
            - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Set<&c>!"
