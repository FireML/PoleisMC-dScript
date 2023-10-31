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
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation plus 10% increase to
    - <&color[#87ceeb]>knockback resistance and attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Philosopher_Helmet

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
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation plus 10% increase to
    - <&color[#87ceeb]>knockback resistance and attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Philosopher_Chestplate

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
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation plus 10% increase to
    - <&color[#87ceeb]>knockback resistance and attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Philosopher_Leggings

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
    - <&color[#87ceeb]>Food provides +25% to hunger and
    - <&color[#87ceeb]>saturation plus 10% increase to
    - <&color[#87ceeb]>knockback resistance and attack speed.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: prefix.30.{color}Philosopher
      PreventAnvil: true
      PreventEnchant: true
      set: Philosopher
      tier: None
      armorpiece: Philosopher_Boots

PhilosopherArmor_Handler:
    type: world
    debug: false
    events:
        on player equips PhilosopherHelmet_Item:
        - if <player.has_permission[prefix.30.{color}Philosopher].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Helmet<&c>!"
          - equip head:air
          - give to:<player.inventory> PhilosopherHelmet_Item
        on player equips PhilosopherChestplate_Item:
        - if <player.has_permission[prefix.30.{color}Philosopher].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> PhilosopherChestplate_Item
        on player equips PhilosopherLeggings_Item:
        - if <player.has_permission[prefix.30.{color}Philosopher].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> PhilosopherLeggings_Item
        on player equips PhilosopherBoots_Item:
        - if <player.has_permission[prefix.30.{color}Philosopher].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#ff8c00]>Philosopher <&c>rank to equip the <&gradient[from=#ff8c00;to=#ffd700]>Philosopher Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> PhilosopherBoots_Item
        on entity knocks back player:
        - determine <player.knockback.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>
        on entity damaged by player:
        - determine <player.attack_cooldown_percent.mul[0.90]> if:<proc[HasFullArmorSet_Proc].context[<player>|Philosopher]>
