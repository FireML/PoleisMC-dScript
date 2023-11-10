CondensedPurpurBlock_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#7353BA]>Condensed Purpur Block
    lore:
    - <empty>
    - <&color[#de7afa]>To be used in the
    - <&color[#de7afa]>Ender Armor recipes.
    flags:
      PreventAnvil: true
      permission: poleis.jobperk.VoidKhaos.0
      set: Ender
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOWRiZjczNDU3YjUzOWRjODFjMzAzOTRiNmY3MmY1N2ExMTNiNDBiOWNiZTliMGFhMDQyZTQ4ZjFjOTE1NWJjNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Purpur_Block|Purpur_Block|Purpur_Block
            - Purpur_Block|Purpur_Block|Purpur_Block
            - Purpur_Block|Purpur_Block|Purpur_Block

LargeEnderPearl_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#7353BA]>Large Ender Pearl
    lore:
    - <empty>
    - <&color[#de7afa]>To be used in the
    - <&color[#de7afa]>Ender Armor recipes.
    flags:
      PreventPlace: true
      permission: poleis.jobperk.VoidKhaos.0
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWNiN2MyMWNjNDNkYzE3Njc4ZWU2ZjE2NTkxZmZhYWIxZjYzN2MzN2Y0ZjZiYmQ4Y2VhNDk3NDUxZDc2ZGI2ZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Ender_Pearl|Ender_Pearl|Ender_Pearl
            - Ender_Pearl|Ender_Pearl|Ender_Pearl
            - Ender_Pearl|Ender_Pearl|Ender_Pearl


EnderHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#7353BA]>
    display name: <&gradient[from=#de7afa;to=#c800fa]>Ender Helmet
    lore:
    - <empty>
    - <&color[#de7afa]>Ender Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents enderman from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#c800fa]>Requires level 25 VoidKhaos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.VoidKhaos.0
      PreventAnvil: true
      PreventEnchant: true
      set: Ender
      tier: None
      armorpiece: Helmet
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - LargeEnderPearl_Item|ChorusFlowerBundle_Item|LargeEnderPearl_Item
        - CompressedObsidian_Item|Leather_Helmet|CompressedObsidian_Item
        - LargeEnderPearl_Item|CondensedPurpurBlock_Item|LargeEnderPearl_Item

EnderChestplate_Item:
    type: item
    debug: false
    material: leather_Chestplate
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#7353BA]>
    display name: <&gradient[from=#de7afa;to=#c800fa]>Ender Chestplate
    lore:
    - <empty>
    - <&color[#de7afa]>Ender Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents enderman from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#c800fa]>Requires level 25 VoidKhaos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.VoidKhaos.0
      PreventAnvil: true
      PreventEnchant: true
      set: Ender
      tier: None
      armorpiece: Chestplate
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - LargeEnderPearl_Item|ChorusFlowerBundle_Item|LargeEnderPearl_Item
        - CompressedObsidian_Item|Leather_Chestplate|CompressedObsidian_Item
        - LargeEnderPearl_Item|CondensedPurpurBlock_Item|LargeEnderPearl_Item

EnderLeggings_Item:
    type: item
    debug: false
    material: leather_Leggings
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#7353BA]>
    display name: <&gradient[from=#de7afa;to=#c800fa]>Ender Leggings
    lore:
    - <empty>
    - <&color[#de7afa]>Ender Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents enderman from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#c800fa]>Requires level 25 VoidKhaos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.VoidKhaos.0
      PreventAnvil: true
      PreventEnchant: true
      set: Ender
      tier: None
      armorpiece: Leggings
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - LargeEnderPearl_Item|ChorusFlowerBundle_Item|LargeEnderPearl_Item
        - CompressedObsidian_Item|Leather_Leggings|CompressedObsidian_Item
        - LargeEnderPearl_Item|CondensedPurpurBlock_Item|LargeEnderPearl_Item

EnderBoots_Item:
    type: item
    debug: false
    material: leather_Boots
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#7353BA]>
    display name: <&gradient[from=#de7afa;to=#c800fa]>Ender Boots
    lore:
    - <empty>
    - <&color[#de7afa]>Ender Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents enderman from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#c800fa]>Requires level 25 VoidKhaos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.VoidKhaos.0
      PreventAnvil: true
      PreventEnchant: true
      set: Ender
      tier: None
      armorpiece: Boots
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - LargeEnderPearl_Item|ChorusFlowerBundle_Item|LargeEnderPearl_Item
        - CompressedObsidian_Item|Leather_Boots|CompressedObsidian_Item
        - LargeEnderPearl_Item|CondensedPurpurBlock_Item|LargeEnderPearl_Item

EnderArmor_Handler:
    type: world
    debug: false
    events:
        on player equips EnderHelmet_Item:
        - if <player.has_permission[poleis.jobperk.VoidKhaos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#c800fa]>VoidKhaos <&c>to equip the <&gradient[from=#de7afa;to=#c800fa]>Ender Helmet<&c>!"
          - equip head:air
          - give to:<player.inventory> <[armor]>
        on player equips EnderChestplate_Item:
        - if <player.has_permission[poleis.jobperk.VoidKhaos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#c800fa]>VoidKhaos <&c>to equip the <&gradient[from=#de7afa;to=#c800fa]>Ender Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> <[armor]>
        on player equips EnderLeggings_Item:
        - if <player.has_permission[poleis.jobperk.VoidKhaos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#c800fa]>VoidKhaos <&c>to equip the <&gradient[from=#de7afa;to=#c800fa]>Ender Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> <[armor]>
        on player equips EnderBoots_Item:
        - if <player.has_permission[poleis.jobperk.VoidKhaos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#c800fa]>VoidKhaos <&c>to equip the <&gradient[from=#de7afa;to=#c800fa]>Ender Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> <[armor]>
        on enderman targets player:
        - determine cancelled if:<proc[HasFullArmorSet_Proc].context[<player>|Ender]>
        on player damaged by enderman:
        - stop if:<proc[HasFullArmorSet_Proc].context[<player>|Ender].not>
        - determine passively cancelled
        - define loc <context.damager.location>
        - remove <context.damager>
        - spawn enderman <[loc]>
        on delta time secondly:
        - foreach <server.online_players> as:__player:
          - define warn false
          - foreach <player.equipment_map.keys> as:slot:
            - define armor <player.equipment_map.get[<[slot]>]>
            - if <[armor].flag[set].if_null[].equals[ender]> && <player.has_permission[poleis.jobperk.voidkhaos.0].not>:
              - take slot:<[slot]> quantity:1
              - give to:<player.inventory> <[armor]>
              - define warn true
          - if <[warn]>:
            - narrate "<proc[servername]> <&c>You must be level 25 <&color[#c800fa]>VoidKhaos <&c>to equip the <&gradient[from=#de7afa;to=#c800fa]>Ender Set<&c>!"

