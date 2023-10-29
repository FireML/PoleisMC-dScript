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
    - <&color[#87ceeb]>
    - <&color[#87ceeb]>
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
    - <&color[#87ceeb]>
    - <&color[#87ceeb]>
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
    - <&color[#87ceeb]>
    - <&color[#87ceeb]>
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
    - <&color[#87ceeb]>
    - <&color[#87ceeb]>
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
        on player equips DeityChestplate_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> DeityChestplate_Item
        on player equips DeityLeggings_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> DeityLeggings_Item
        on player equips DeityBoots_Item:
        - if <player.has_permission[prefix.90.{color}Deity].not>:
          - narrate "<proc[servername]> <&c>You must be the <&color[#9932cc]>Deity <&c>rank to equip the <&gradient[from=#9932cc;to=#c30df7]>Deity Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> DeityBoots_Item
