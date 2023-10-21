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
    - <&color[#B87333]>Combine with a piece of armor
    - <&color[#B87333]>in a crafting table to
    - <&color[#B87333]>upgrade the piece to Copper.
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
        - air|end_crystal|air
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
    - <&color[#FFD700]>Combine with copper tiered
    - <&color[#FFD700]>armor in a crafting table to
    - <&color[#FFD700]>upgrade the piece to Gold.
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
        - CopperTier_Shard_Item|music_disc_5|CopperTier_Shard_Item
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
    - <&9>Combine with Gold tiered
    - <&9>armor in a crafting table to
    - <&9>upgrade the piece to Lapis.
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
        - GoldTier_Shard_Item|creeper_banner_pattern|GoldTier_Shard_Item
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
    - <&c>Combine with Lapis tiered
    - <&c>armor in a crafting table to
    - <&c>upgrade the piece to Redstone.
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
        - LapisTier_Shard_Item|enchanted_golden_apple|LapisTier_Shard_Item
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
    - <&color[#A19D94]>Combine with Redstone tiered
    - <&color[#A19D94]>armor in a crafting table to
    - <&color[#A19D94]>upgrade the piece to Iron.
    - <empty>
    - <&color[#9966CC]>Iron tier is max tier..
    - <&color[#9966CC]>or is it?...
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
        - RedstoneTier_Shard_Item|dragon_egg|RedstoneTier_Shard_Item
        - CompressedPumpkinPie_Item|QuartzBundle_Item|CompressedPumpkinPie_Item
