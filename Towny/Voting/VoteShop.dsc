VoteShop_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&2><&l>Vote Shop<&co> <&color[#016064]><&l><player.flag[votePoints].if_null[Vote to get]> points!
    slots:
    - [] [VoteShop_Voting_Helmet] [VoteShop_Voting_Chestplate] [VoteShop_Voting_Elytra] [VoteShop_Voting_Leggings] [VoteShop_Voting_Boots] [] [VoteShop_Your_Player_Head] []
    - [] [VoteShop_Voting_Pickaxe] [VoteShop_Voting_Shovel] [VoteShop_Voting_Axe] [] [VoteShop_Voting_Hoe] [VoteShop_Voting_FishingRod] [VoteShop_Voting_Shears] []
    - [] [] [VoteShop_Voting_Bow] [VoteShop_Voting_Crossbow] [VoteShop_Voting_Shield] [VoteShop_Voting_Sword] [VoteShop_Voting_Trident] [] []
    - [] [VoteShop_1k_Money] [VoteShop_2k_Money] [VoteShop_5k_Money] [VoteShop_10k_Money] [VoteShop_25k_Money] [VoteShop_50k_Money] [VoteShop_100k_Money] []
    - [] [VoteShop_5m_Fly] [VoteShop_10m_Fly] [VoteShop_20m_Fly] [] [VoteShop_30m_Fly] [VoteShop_45m_Fly] [VoteShop_60m_Fly] []
    - [] [] [] [VoteShop_Uncommon_CrateKey] [] [VoteShop_Rare_CrateKey] [] [] []

VoteShop_Voting_Helmet:
    type: item
    debug: false
    material: VotingHelmet_Item
    flags:
        voteshop_cost: 30
        voteshop_maxPurchase: 3
        voteshop_id: Voting_Helmet
        command: customitem votinghelmet_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Helmet
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>30 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Helmet]> <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased

VoteShop_Voting_Chestplate:
    type: item
    debug: false
    material: VotingChestplate_Item
    flags:
        voteshop_cost: 48
        voteshop_maxPurchase: 3
        voteshop_id: Voting_Chestplate
        command: customitem votingchestplate_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Chestplate
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>48 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Chestplate]> <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased

VoteShop_Voting_Elytra:
    type: item
    debug: false
    material: VotingElytra_Item
    flags:
        voteshop_cost: 50
        voteshop_maxPurchase: 3
        voteshop_id: Voting_Elytra
        command: customitem votingelytra_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Elytra
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>50 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Elytra]> <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased

VoteShop_Voting_Leggings:
    type: item
    debug: false
    material: VotingLeggings_Item
    flags:
        voteshop_cost: 42
        voteshop_maxPurchase: 3
        voteshop_id: Voting_Leggings
        command: customitem votingleggings_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Leggings
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>42 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Leggings]> <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased

VoteShop_Voting_Boots:
    type: item
    debug: false
    material: VotingBoots_Item
    flags:
        voteshop_cost: 24
        voteshop_maxPurchase: 3
        voteshop_id: Voting_Boots
        command: customitem votingboots_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Boots
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>24 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Boots]> <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased

VoteShop_Your_Player_Head:
    type: item
    debug: false
    material: player_head
    flags:
        voteshop_cost: 100
        voteshop_maxPurchase: -1
        voteshop_id: Your_Player_Head
        command: awardhead {player}
    mechanisms:
        skull_skin: <player.skull_skin.if_null[8c97e9bc-ec74-4e02-bf9e-37d1852e7ea6]>
    display name: <&b>Your Player Head
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>100 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_Voting_Pickaxe:
    type: item
    debug: false
    material: VotingPickaxe_Item
    flags:
        voteshop_cost: 15
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Pickaxe
        command: customitem votingpickaxe_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Pickaxe
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Pickaxe]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Shovel:
    type: item
    debug: false
    material: VotingShovel_Item
    flags:
        voteshop_cost: 15
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Shovel
        command: customitem votingshovel_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Shovel
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Shovel]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Axe:
    type: item
    debug: false
    material: VotingAxe_Item
    flags:
        voteshop_cost: 15
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Axe
        command: customitem votingaxe_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Axe
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Axe]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Hoe:
    type: item
    debug: false
    material: VotingHoe_Item
    flags:
        voteshop_cost: 15
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Hoe
        command: customitem votinghoe_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Hoe
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Hoe]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_FishingRod:
    type: item
    debug: false
    material: VotingFishingRod_Item
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: 10
        voteshop_id: Voting_FishingRod
        command: customitem votingfishingrod_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Fishing Rod
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_FishingRod]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Shears:
    type: item
    debug: false
    material: VotingShears_Item
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Shears
        command: customitem votingshears_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Shears
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Shears]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Sword:
    type: item
    debug: false
    material: VotingSword_Item
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Sword
        command: customitem votingsword_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Sword
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Sword]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Bow:
    type: item
    debug: false
    material: VotingBow_Item
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Bow
        command: customitem votingbow_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Bow
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Bow]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Crossbow:
    type: item
    debug: false
    material: VotingCrossbow_Item
    flags:
        voteshop_cost: 15
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Crossbow
        command: customitem votingcrossbow_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Crossbow
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Crossbow]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Trident:
    type: item
    debug: false
    material: VotingTrident_Item
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Trident
        command: customitem votingtrident_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Trident
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Trident]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Voting_Shield:
    type: item
    debug: false
    material: VotingShield_Item
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: 10
        voteshop_id: Voting_Shield
        command: customitem votingshield_item 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Shield
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]><proc[GetPurchased_Proc].context[<player.if_null[<server.match_offline_player[P3ng_in]>]>|Voting_Shield]> <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased

VoteShop_Uncommon_CrateKey:
    type: item
    debug: false
    material: tripwire_hook
    flags:
        voteshop_cost: 10
        voteshop_maxPurchase: -1
        voteshop_id: Uncommon_CrateKey
        command: cc give p Uncommon_Crate 1 {player}
    enchantments:
    - Unbreaking:1
    mechanisms:
        hides: enchants
    display name: <&2><&l>Uncommon Crate Key
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>10 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_Rare_CrateKey:
    type: item
    debug: false
    material: tripwire_hook
    flags:
        voteshop_cost: 40
        voteshop_maxPurchase: -1
        voteshop_id: Rare_CrateKey
        command: cc give p Rare_Crate 1 {player}
    enchantments:
    - Unbreaking:1
    mechanisms:
        hides: enchants
    display name: <&9><&l>Rare Crate Key
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>40 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_1k_Money:
    type: item
    debug: false
    material: paper
    flags:
        voteshop_cost: 5
        voteshop_maxPurchase: -1
        voteshop_id: 1k_Money
        command: money give {player} -s 1000
    mechanisms:
        quantity: 1
    display name: <&6>☧ 1,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>5 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_2k_Money:
    type: item
    debug: false
    material: paper
    flags:
        voteshop_cost: 8
        voteshop_maxPurchase: -1
        voteshop_id: 2k_Money
        command: money give {player} -s 2000
    mechanisms:
        quantity: 2
    display name: <&6>☧ 2,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>8 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_5k_Money:
    type: item
    debug: false
    material: paper
    flags:
        voteshop_cost: 15
        voteshop_maxPurchase: -1
        voteshop_id: 5k_Money
        command: money give {player} -s 5000
    mechanisms:
        quantity: 5
    display name: <&6>☧ 5,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_10k_Money:
    type: item
    debug: false
    material: paper
    flags:
        voteshop_cost: 20
        voteshop_maxPurchase: -1
        voteshop_id: 10k_Money
        command: money give {player} -s 10000
    mechanisms:
        quantity: 10
    display name: <&6>☧ 10,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_25k_Money:
    type: item
    debug: false
    material: paper
    flags:
        voteshop_cost: 45
        voteshop_maxPurchase: -1
        voteshop_id: 25k_Money
        command: money give {player} -s 25000
    mechanisms:
        quantity: 25
    display name: <&6>☧ 25,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>45 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_50k_Money:
    type: item
    debug: false
    material: paper
    flags:
        voteshop_cost: 80
        voteshop_maxPurchase: -1
        voteshop_id: 50k_Money
        command: money give {player} -s 50000
    mechanisms:
        quantity: 50
    display name: <&6>☧ 50,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>80 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_100k_Money:
    type: item
    debug: false
    material: gold_nugget
    flags:
        voteshop_cost: 140
        voteshop_maxPurchase: -1
        voteshop_id: 100k_Money
        command: money give {player} -s 100000
    display name: <&6>☧ 100,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>140 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_5m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        voteshop_cost: 10
        voteshop_maxPurchase: -1
        voteshop_id: 5m_Fly
        command: flightcharge add {player} 300
    mechanisms:
        quantity: 5
    display name: <&color[#87CEEB]>5 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>10 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_10m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        voteshop_cost: 19
        voteshop_maxPurchase: -1
        voteshop_id: 10m_Fly
        command: flightcharge add {player} 600
    mechanisms:
        quantity: 10
    display name: <&color[#87CEEB]>10 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>19 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_20m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        voteshop_cost: 36
        voteshop_maxPurchase: -1
        voteshop_id: 20m_Fly
        command: flightcharge add {player} 1200
    mechanisms:
        quantity: 20
    display name: <&color[#87CEEB]>20 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>36 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_30m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        voteshop_cost: 51
        voteshop_maxPurchase: -1
        voteshop_id: 30m_Fly
        command: flightcharge add {player} 1800
    mechanisms:
        quantity: 30
    display name: <&color[#87CEEB]>30 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>51 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_45m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        voteshop_cost: 72
        voteshop_maxPurchase: -1
        voteshop_id: 45m_Fly
        command: flightcharge add {player} 2700
    mechanisms:
        quantity: 45
    display name: <&color[#87CEEB]>45 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>72 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

VoteShop_60m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        voteshop_cost: 90
        voteshop_maxPurchase: -1
        voteshop_id: 60m_Fly
        command: flightcharge add {player} 3600
    mechanisms:
        quantity: 60
    display name: <&color[#87CEEB]>60 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>90 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!

PurchaseItem_Handler:
    type: world
    debug: false
    events:
      on player clicks item in VoteShop_GUI priority:-1:
      - define item <context.item>
      - define item_id <[item].flag[voteshop_id]>
      - define maximum <[item].flag[voteshop_maxpurchase]>
      - define needed <[item].flag[voteshop_cost]>
      - inject purchaseitem_task

PurchaseItem_Task:
    type: task
    debug: false
    script:
    - if <[item].exists.not> || <player.exists.not> || <[item_id].exists.not> || <[maximum].exists.not> || <[maximum].is_integer.not> || <[needed].exists.not> || <[needed].is_integer.not>:
        - stop
    - define currentTotal <proc[getpurchased_proc].context[<player>|<[item_id]>]>
    - if <[maximum]> != -1 && <[currentTotal]> >= <[maximum]>:
        - narrate "<proc[servername]> <&c>You cannot buy any more of this item!"
        - determine cancelled
    - if <player.flag[votepoints].if_null[0]> < <[needed]>:
        - narrate "<proc[servername]> <&c>You don't have enough vote points!"
        - determine cancelled
    - flag <player> votepoints:-:<[needed]>
    - flag <player> voteshop.purchased.<[item_id]>:++
    - narrate "<proc[servername]> <&a>Purchased <[item].display> <&a>for <[needed]> Vote Points!"
    - inventory open d:VoteShop_GUI

GetPurchased_Proc:
    type: procedure
    debug: false
    definitions: __player|item_id
    script:
    - determine <player.flag[voteshop.purchased.<[item_id]>].if_null[0]>