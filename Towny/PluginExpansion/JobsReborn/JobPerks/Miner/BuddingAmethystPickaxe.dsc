BuddingAmethystPickaxe_Item:
    type: item
    debug: false
    material: netherite_pickaxe
    display name: <&5>Budding Amethyst Pickaxe
    lore:
    - <empty>
    - <&d>Only breaks Budding Amethyst
    - <&d>Can break 3 blocks total
    flags:
      uses: 3
      permission: poleis.jobperk.miner.0
      PreventAnvil: true
      PreventEnchant: true
    recipes:
      1:
        type: shaped
        output_quantity: 1
        input:
        - AmethystClusterBundle_Item|AmethystClusterBundle_Item|AmethystClusterBundle_Item
        - CompressedAmethystBlock_Item|netherite_pickaxe|budding_amethyst
        - AmethystShardBundle_Item|AmethystShardBundle_Item|AmethystShardBundle_Item

BuddingAmethystPickaxe_Handler:
    type: world
    debug: false
    events:
        on player breaks block with:BuddingAmethystPickaxe_Item:
        - determine cancelled if:<context.material.equals[<material[budding_amethyst]>].not>
        - determine cancelled if:<player.has_flag[NoAmethystProtect].not>
        - if <player.has_permission[poleis.jobperk.miner.0].not>:
          - narrate "<proc[servername]> <&c>You must be a level 25 <&color[#858177]>Miner <&c>to use this!"
          - determine cancelled
        - drop if:<player.has_flag[NoAmethystProtect]> budding_amethyst <context.location> quantity:1
        - inventory flag slot:hand uses:<player.item_in_hand.flag[uses].if_null[0].sub[1]>
        - if <player.item_in_hand.flag[uses].if_null[0]> <= 0:
            - take iteminhand quantity:1
            - narrate "<proc[servername]> <&c>Your budding amethyst pickaxe broke!"
