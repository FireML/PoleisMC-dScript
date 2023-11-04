MortalHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - blast_protection:1
    - fire_protection:1
    - projectile_protection:1
    - protection:1
    - respiration:1
    - thorns:1
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#0de2e8]>
    display name: <&gradient[from=#8b0000;to=#ff6347]>Mortal Helmet
    lore:
    - <empty>
    - <&color[#c43824]>Mortal Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. Positive saturation foods provide
    - <&color[#87ceeb]>   ~25% more hunger and saturation.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Mortal
      tier: None
      armorpiece: Mortal_Helmet

MortalChestplate_Item:
    type: item
    debug: false
    material: leather_Chestplate
    enchantments:
    - blast_protection:1
    - fire_protection:1
    - projectile_protection:1
    - protection:1
    - thorns:1
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#0de2e8]>
    display name: <&gradient[from=#8b0000;to=#ff6347]>Mortal Chestplate
    lore:
    - <empty>
    - <&color[#c43824]>Mortal Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. Positive saturation foods provide
    - <&color[#87ceeb]>   ~25% more hunger and saturation.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Mortal
      tier: None
      armorpiece: Mortal_Chestplate

MortalLeggings_Item:
    type: item
    debug: false
    material: leather_Leggings
    enchantments:
    - blast_protection:1
    - fire_protection:1
    - projectile_protection:1
    - protection:1
    - thorns:1
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#0de2e8]>
    display name: <&gradient[from=#8b0000;to=#ff6347]>Mortal Leggings
    lore:
    - <empty>
    - <&color[#c43824]>Mortal Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. Positive saturation foods provide
    - <&color[#87ceeb]>   ~25% more hunger and saturation.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Mortal
      tier: None
      armorpiece: Mortal_Leggings

MortalBoots_Item:
    type: item
    debug: false
    material: leather_Boots
    enchantments:
    - blast_protection:1
    - fire_protection:1
    - projectile_protection:1
    - protection:1
    - soul_speed:1
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#0de2e8]>
    display name: <&gradient[from=#8b0000;to=#ff6347]>Mortal Boots
    lore:
    - <empty>
    - <&color[#c43824]>Mortal Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>1. Positive saturation foods provide
    - <&color[#87ceeb]>   ~25% more hunger and saturation.
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      PreventAnvil: true
      PreventEnchant: true
      set: Mortal
      tier: None
      armorpiece: Mortal_Boots

MortalArmor_Handler:
    type: world
    debug: false
    events:
        on player consumes item:
        - if <proc[HasFullArmorSet_Proc].context[<player>|Mortal]>:
          - if <context.item> != potion && <context.item.script.name> != Chef_HungerApple_Item && <context.item> != pufferfish && <context.item> != spider_eye && <context.item> != rotten_flesh && <context.item> != raw_chicken:
            - adjust <player> saturation:<player.saturation.add[<player.saturation.mul[0.25].round_to_precision[0.5]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Mortal]>
            - adjust <player> food_level:<player.food_level.add[<player.food_level.mul[0.25].round_to_precision[1]>]> if:<proc[HasFullArmorSet_Proc].context[<player>|Mortal]>
