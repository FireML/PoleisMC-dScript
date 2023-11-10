CondensedHoneycomb_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#E9AB17]>Condensed Honeycomb
    lore:
    - <empty>
    - <&color[#ead1a8]>To be used in the
    - <&color[#ead1a8]>beekeeper suit recipes.
    flags:
      PreventPlace: true
      permission: poleis.jobperk.aristos.0
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDE1NDkxMzJkYmM4NzVkNjM5ZDY3ZDkzY2M3MTNlOTQxYmIxNmM5NjRkMGE2MmU4YzY3OTRiZDNkZTZmZjgifX19
    recipes:
        1:
            type: shaped
            input:
            - Honeycomb_Block|Honeycomb_Block|Honeycomb_Block
            - Honeycomb_Block|Honeycomb_Block|Honeycomb_Block
            - Honeycomb_Block|Honeycomb_Block|Honeycomb_Block

LargeHoneyBlock_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#E9AB17]>Large Honey Block
    lore:
    - <empty>
    - <&color[#ead1a8]>To be used in the
    - <&color[#ead1a8]>beekeeper suit recipes.
    flags:
      PreventPlace: true
      permission: poleis.jobperk.aristos.0
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYmI5OTYwZWFkZTJkY2I2ZTc0NGM3ZDA4NGRlZjAwNTk5ZmU3MzI3ZTM5NzNjZDJjYTBhZjRhMmExZTZlYWMwOCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Honey_Block|Honey_Block|Honey_Block
            - Honey_Block|Honey_Block|Honey_Block
            - Honey_Block|Honey_Block|Honey_Block

BoquetDandelion_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#E9AB17]>Dandelion Boquet
    lore:
    - <empty>
    - <&color[#ead1a8]>To be used in the
    - <&color[#ead1a8]>beekeeper suit recipes.
    flags:
      PreventPlace: true
      permission: poleis.jobperk.aristos.0
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYmE1NGUzNjc2YzM4MDczNTA4ZjQzOTA4YjgwM2Q5YjMwYTFlZWNkMzE0MzNkYzZlMmRlODgxYTY5MDNiMjMzNyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Dandelion|Dandelion|Dandelion
            - Dandelion|Dandelion|Dandelion
            - Dandelion|Dandelion|Dandelion

LargeBeehive_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#E9AB17]>Large Beehive
    lore:
    - <empty>
    - <&color[#ead1a8]>To be used in the
    - <&color[#ead1a8]>beekeeper suit recipes.
    flags:
      PreventPlace: true
      permission: poleis.jobperk.aristos.0
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTRjY2FhOWFhYjg2Nzg0NmE0MDgxMzBiNTNkZjFlZjdkNjEzYjhmMDU0Y2IyMzVhM2EzMTJiY2IzZTk1MjY4NCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Beehive|Beehive|Beehive
            - Beehive|Beehive|Beehive
            - Beehive|Beehive|Beehive


BeekeeperHelmet_Item:
    type: item
    debug: false
    material: leather_helmet
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#E9AB17]>
    display name: <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Helmet
    lore:
    - <empty>
    - <&color[#ead1a8]>Beekeeper Set - Helmet
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents bees from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#eba937]>Requires level 25 Aristos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.aristos.0
      PreventAnvil: true
      PreventEnchant: true
      set: beekeeper
      tier: None
      armorpiece: Helmet
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - CondensedHoneycomb_Item|LargeHoneyBlock_Item|CondensedHoneycomb_Item
        - BoquetDandelion_Item|Leather_Helmet|BoquetDandelion_Item
        - CondensedHoneycomb_Item|LargeBeehive_Item|CondensedHoneycomb_Item

BeekeeperChestplate_Item:
    type: item
    debug: false
    material: leather_Chestplate
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#E9AB17]>
    display name: <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Chestplate
    lore:
    - <empty>
    - <&color[#ead1a8]>Beekeeper Set - Chestplate
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents bees from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#eba937]>Requires level 25 Aristos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.aristos.0
      PreventAnvil: true
      PreventEnchant: true
      set: beekeeper
      tier: None
      armorpiece: Chestplate
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - CondensedHoneycomb_Item|LargeHoneyBlock_Item|CondensedHoneycomb_Item
        - BoquetDandelion_Item|Leather_Chestplate|BoquetDandelion_Item
        - CondensedHoneycomb_Item|LargeBeehive_Item|CondensedHoneycomb_Item

BeekeeperLeggings_Item:
    type: item
    debug: false
    material: leather_Leggings
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#E9AB17]>
    display name: <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Leggings
    lore:
    - <empty>
    - <&color[#ead1a8]>Beekeeper Set - Leggings
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents bees from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#eba937]>Requires level 25 Aristos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.aristos.0
      PreventAnvil: true
      PreventEnchant: true
      set: beekeeper
      tier: None
      armorpiece: Leggings
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - CondensedHoneycomb_Item|LargeHoneyBlock_Item|CondensedHoneycomb_Item
        - BoquetDandelion_Item|Leather_Leggings|BoquetDandelion_Item
        - CondensedHoneycomb_Item|LargeBeehive_Item|CondensedHoneycomb_Item

BeekeeperBoots_Item:
    type: item
    debug: false
    material: leather_Boots
    enchantments:
    - unbreaking:4
    mechanisms:
      hides:
      - dye
      color: <&color[#E9AB17]>
    display name: <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Boots
    lore:
    - <empty>
    - <&color[#ead1a8]>Beekeeper Set - Boots
    - <empty>
    - <&color[#87ceeb]><&n>Wearing Full Set Bonus
    - <&color[#87ceeb]>Prevents bees from
    - <&color[#87ceeb]>being angry with you.
    - <empty>
    - <&color[#eba937]>Requires level 25 Aristos to wear
    - <empty>
    - <&color[#FFA500]>Tier: None
    flags:
      permission: poleis.jobperk.aristos.0
      PreventAnvil: true
      PreventEnchant: true
      set: beekeeper
      tier: None
      armorpiece: Boots
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - CondensedHoneycomb_Item|LargeHoneyBlock_Item|CondensedHoneycomb_Item
        - BoquetDandelion_Item|Leather_Boots|BoquetDandelion_Item
        - CondensedHoneycomb_Item|LargeBeehive_Item|CondensedHoneycomb_Item

BeekeeperSuit_Handler:
    type: world
    debug: false
    events:
        on player equips BeekeeperHelmet_Item:
        - if <player.has_permission[poleis.jobperk.aristos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#eba937]>Aristos <&c>to equip the <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Helmet<&c>!"
          - equip head:air
          - give to:<player.inventory> <[armor]>
        on player equips BeekeeperChestplate_Item:
        - if <player.has_permission[poleis.jobperk.aristos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#eba937]>Aristos <&c>to equip the <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Chestplate<&c>!"
          - equip chest:air
          - give to:<player.inventory> <[armor]>
        on player equips BeekeeperLeggings_Item:
        - if <player.has_permission[poleis.jobperk.aristos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#eba937]>Aristos <&c>to equip the <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Leggings<&c>!"
          - equip legs:air
          - give to:<player.inventory> <[armor]>
        on player equips BeekeeperBoots_Item:
        - if <player.has_permission[poleis.jobperk.aristos.0].not>:
          - define armor <context.new_item>
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#eba937]>Aristos <&c>to equip the <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Boots<&c>!"
          - equip boots:air
          - give to:<player.inventory> <[armor]>
        on bee targets player:
        - determine cancelled if:<proc[HasFullArmorSet_Proc].context[<player>|beekeeper]>
        on player damaged by bee:
        - determine passively cancelled if:<proc[HasFullArmorSet_Proc].context[<player>|beekeeper]>
        - adjust <context.damager> anger:1t
        on delta time secondly:
        - foreach <server.online_players> as:__player:
          - define warn false
          - foreach <player.equipment_map.keys> as:slot:
            - define armor <player.equipment_map.get[<[slot]>]>
            - if <[armor].flag[set].if_null[].equals[beekeeper]> && <player.has_permission[poleis.jobperk.aristos.0].not>:
              - take slot:<[slot]> quantity:1
              - give to:<player.inventory> <[armor]>
              - define warn true
          - if <[warn]>:
            - narrate "<proc[servername]> <&c>You must be level 25 <&color[#eba937]>Aristos <&c>to equip the <&gradient[from=#ead1a8;to=#eba937]>Beekeeper Set<&c>!"
