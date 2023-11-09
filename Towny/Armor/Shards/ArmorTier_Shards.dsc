CopperTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 301
    display name: <&color[#B87333]>Copper Tier Shard
    lore:
    - <empty>
    - <&color[#DA8A67]>The first tier shard to upgrade
    - <&color[#DA8A67]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>If applicable: Add level 1 useful enchants (all)
    - <&color[#87CEEB]>+4.25% Knockback Resistance
    - <&color[#87CEEB]>+4.25% Increase to attack speed
    - <&color[#87CEEB]>+3% Faster Eating/Drinking
    - <&color[#87CEEB]>Faster health regeneration (requires full Copper Tier Set to be worn)
    - <empty>
    - <&color[#B87333]>Right click a None tier armor
    - <&color[#B87333]>in your inventory with this shard
    - <&color[#B87333]>to upgrade the piece to Copper.
    - <empty>
    - <&color[#FFD700]>Next Tier: Gold
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Copper
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedCopper_Item|CopperBlockBundle_Item|Compact_RefinedCopper_Item
        - air|conduit|air
        - CompressedBakedPotato_Item|QuartzBundle_Item|CompressedBakedPotato_Item

GoldTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 302
    display name: <&color[#FFD700]>Gold Tier Shard
    lore:
    - <empty>
    - <&color[#FDDC5C]>The second tier shard to upgrade
    - <&color[#FDDC5C]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>If applicable: Add level to max level 5 enchants
    - <&color[#87CEEB]>+2% Attack Damage
    - <&color[#87CEEB]>+2% Attack Speed
    - <&color[#87CEEB]>+2% Faster Eating/Drinking
    - <&color[#87CEEB]>Luck I (requires full Gold Tier Set to be worn)
    - <empty>
    - <&color[#FFD700]>Right click Copper tiered armor
    - <&color[#FFD700]>in your inventory with this shard
    - <&color[#FFD700]>to upgrade the piece to Gold.
    - <empty>
    - <&9>Next Tier: Lapis
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Gold
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedGold_Item|GoldBlockBundle_Item|Compact_RefinedGold_Item
        - CopperTier_Shard_Item|end_crystal|CopperTier_Shard_Item
        - CompressedBread_Item|QuartzBundle_Item|CompressedBread_Item

LapisTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 303
    display name: <&9>Lapis Tier Shard
    lore:
    - <empty>
    - <&color[#ADD8E6]>The third tier shard to upgrade
    - <&color[#ADD8E6]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>If applicable: Add level to max level 5, 3, and 4 enchants
    - <&color[#87CEEB]>+2% Knockback Resistance
    - <&color[#87CEEB]>+4.25% Attack Damage
    - <&color[#87CEEB]>+2 Armor Toughness
    - <&color[#87CEEB]>+1 Max health
    - <empty>
    - <&9>Right click Gold tiered armor
    - <&9>in your inventory with this shard
    - <&9>to upgrade the piece to Lapis.
    - <empty>
    - <&c>Next Tier: Redstone
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Lapis
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedLapis_Item|LapisBlockBundle_Item|Compact_RefinedLapis_Item
        - GoldTier_Shard_Item|beacon|GoldTier_Shard_Item
        - CompressedCookedPorkchop_Item|QuartzBundle_Item|CompressedCookedPorkchop_Item

RedstoneTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 304
    display name: <&c>Redstone Tier Shard
    lore:
    - <empty>
    - <&color[#FFCCCB]>The fourth tier shard to upgrade
    - <&color[#FFCCCB]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>If applicable: Add level to max level 5 and 4 enchants
    - <&color[#87CEEB]>+1 Armor
    - <&color[#87CEEB]>+17% More overall durability
    - <&color[#87CEEB]>Faster health regeneration (requires full Redstone Tier Set to be worn)
    - <&color[#87CEEB]>Luck II (requires full Redstone Tier Set to be worn)
    - <empty>
    - <&c>Right click Lapis tiered armor
    - <&c>in your inventory with this shard
    - <&c>to upgrade the piece to Redstone.
    - <empty>
    - <&color[#A19D94]>Next Tier: Iron
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Redstone
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedRedstone_Item|RedstoneBlockBundle_Item|Compact_RefinedRedstone_Item
        - LapisTier_Shard_Item|music_disc_5|LapisTier_Shard_Item
        - CompressedCookie_Item|QuartzBundle_Item|CompressedCookie_Item

IronTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 305
    display name: <&color[#A19D94]>Iron Tier Shard
    lore:
    - <empty>
    - <&color[#D3D3D3]>The fifth tier shard to upgrade
    - <&color[#D3D3D3]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>All current enchants at max level
    - <&color[#87CEEB]>+1 Armor Toughness
    - <&color[#87CEEB]>+17% Less Durability Use
    - <&color[#87CEEB]>+1 Max health
    - <&color[#87CEEB]>Wither I (requires full Iron Tier Set to be worn)
    - <empty>
    - <&color[#A19D94]>Right click Redstone tiered armor
    - <&color[#A19D94]>in your inventory with this shard
    - <&color[#A19D94]>to upgrade the piece to Iron.
    - <empty>
    - <&color[#B9F2FF]>Next Tier: Diamond
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Iron
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedIron_Item|IronBlockBundle_Item|Compact_RefinedIron_Item
        - RedstoneTier_Shard_Item|creeper_banner_pattern|RedstoneTier_Shard_Item
        - CompressedPumpkinPie_Item|QuartzBundle_Item|CompressedPumpkinPie_Item
DiamondTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 306
    display name: <&color[#B9F2FF]>Diamond Tier Shard
    lore:
    - <empty>
    - <&color[#D5FFFF]>The sixth tier shard to upgrade
    - <&color[#D5FFFF]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>+1 to all max vanilla enchant levels
    - <&color[#87CEEB]>+1 Armor
    - <&color[#87CEEB]>+8% More Durability
    - <&color[#87CEEB]>Wither II (requires full Diamond Tier Set to be worn)
    - <&color[#87CEEB]>Haste I (requires full Diamond Tier Set to be worn)
    - <empty>
    - <&color[#B9F2FF]>Right click Iron tiered armor
    - <&color[#B9F2FF]>in your inventory with this shard
    - <&color[#B9F2FF]>to upgrade the piece to Diamond.
    - <empty>
    - <&color[#50C878]>Next Tier: Emerald
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Diamond
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedDiamond_Item|DiamondBlockBundle_Item|Compact_RefinedDiamond_Item
        - IronTier_Shard_Item|enchanted_golden_apple|IronTier_Shard_Item
        - CompressedRabbitStew_Item|QuartzBundle_Item|CompressedRabbitStew_Item
EmeraldTier_Shard_Item:
    type: item
    debug: false
    material: quartz
    mechanisms:
      custom_model_data: 307
    display name: <&color[#50C878]>Emerald Tier Shard
    lore:
    - <empty>
    - <&color[#CCE1CB]>The seventh tier shard to upgrade
    - <&color[#CCE1CB]>your armor to the next level.
    - <empty>
    - <&color[#87CEEB]><&n>Will update the following to the piece<&co>
    - <&color[#87CEEB]>+8% Less Durability Use
    - <&color[#87CEEB]>+1 Max health
    - <&color[#87CEEB]>Haste II (requires full set to be worn and Emerald Tier)
    - <&color[#87CEEB]>Fire Resistance I (requires full Emerald Tier Set to be worn)
    - <empty>
    - <&color[#50C878]>Right click Diamond tiered armor
    - <&color[#50C878]>in your inventory with this shard
    - <&color[#50C878]>to upgrade the piece to Emerald.
    - <empty>
    flags:
      PreventAnvil: true
      PreventEnchant: true
      tier: Emerald
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - Compact_RefinedEmerald_Item|EmeraldBlockBundle_Item|Compact_RefinedEmerald_Item
        - DiamondTier_Shard_Item|dragon_egg|DiamondTier_Shard_Item
        - CompressedGoldenApple_Item|QuartzBundle_Item|CompressedGoldenApple_Item
