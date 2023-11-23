## This is a default GUI. If you need help, let me know and i'll help with it
VoteShop_GUI:
    type: inventory
    inventory: chest
    gui: true
    title: <&2><&l>Vote Shop<&co> <&color[#016064]><&l><player.flag[votePoints].if_null[Vote to get]> points!
    slots:
    - [] [Voting_Helmet] [Voting_Chestplate] [Voting_Elytra] [Voting_Leggings] [Voting_Boots] [] [Your_Player_Head] []
    - [] [Voting_Pickaxe] [Voting_Shovel] [Voting_Axe] [] [Voting_Hoe] [Voting_FishingRod] [Voting_Shears] []
    - [] [] [Voting_Bow] [Voting_Crossbow] [Voting_Shield] [Voting_Sword] [Voting_Trident] [] []
    - [] [1k_Money] [2k_Money] [5k_Money] [10k_Money] [25k_Money] [50k_Money] [100k_Money] []
    - [] [5m_Fly] [10m_Fly] [20m_Fly] [] [30m_Fly] [45m_Fly] [60m_Fly] []
    - [] [] [] [Uncommon_CrateKey] [] [Rare_CrateKey] [] [] []

Voting_Helmet:
    type: item
    debug: false
    material: VotingHelmet_Item
    flags:
        command: customitem voting_helmet 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Helmet
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>30 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased
Voting_Chestplate:
    type: item
    debug: false
    material: VotingChestplate_Item
    flags:
        command: customitem voting_chestplate 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Chestplate
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>48 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased
Voting_Elytra:
    type: item
    debug: false
    material: VotingElytra_Item
    flags:
        command: customitem voting_elytra 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Elytra
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>50 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased
Voting_Leggings:
    type: item
    debug: false
    material: VotingLeggings_Item
    flags:
        command: customitem voting_leggings 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Leggings
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>42 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased
Voting_Boots:
    type: item
    debug: false
    material: VotingBoots_Item
    flags:
        command: customitem voting_boots 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Boots
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>24 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>3 <&color[#32cd32]>Purchased
Your_Player_Head:
    type: item
    debug: false
    material: player_head
    flags:
        command: awardhead {player}
    mechanisms:
        skull_skin: <player.skull_skin.if_null[8c97e9bc-ec74-4e02-bf9e-37d1852e7ea6]>
    display name: <&b>Your Player Head
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>100 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
Voting_Pickaxe:
    type: item
    debug: false
    material: VotingPickaxe_Item
    flags:
        command: customitem voting_pickaxe 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Pickaxe
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Shovel:
    type: item
    debug: false
    material: VotingShovel_Item
    flags:
        command: customitem voting_shovel 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Shovel
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Axe:
    type: item
    debug: false
    material: VotingAxe_Item
    flags:
        command: customitem voting_axe 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Axe
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Hoe:
    type: item
    debug: false
    material: VotingHoe_Item
    flags:
        command: customitem voting_hoe 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Hoe
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_FishingRod:
    type: item
    debug: false
    material: VotingFishingRod_Item
    flags:
        command: customitem voting_fishingrod 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Fishing Rod
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Shears:
    type: item
    debug: false
    material: VotingShears_Item
    flags:
        command: customitem voting_shears 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Shears
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Sword:
    type: item
    debug: false
    material: VotingSword_Item
    flags:
        command: customitem voting_sword 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Sword
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Bow:
    type: item
    debug: false
    material: VotingBow_Item
    flags:
        command: customitem voting_bow 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Bow
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Crossbow:
    type: item
    debug: false
    material: VotingCrossbow_Item
    flags:
        command: customitem voting_crossbow 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Crossbow
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Trident:
    type: item
    debug: false
    material: VotingTrident_Item
    flags:
        command: customitem voting_trident 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Trident
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Voting_Shield:
    type: item
    debug: false
    material: VotingShield_Item
    flags:
        command: customitem voting_shield 1 {player}
    display name: <&gradient[from=#FFFFFF;to=#FFA500]>Voting Shield
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#e8c00d]># Purchased <&f>/ <&color[#e8270d]>10 <&color[#32cd32]>Purchased
Uncommon_CrateKey:
    type: item
    debug: false
    material: tripwire_hook
    flags:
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
Rare_CrateKey:
    type: item
    debug: false
    material: tripwire_hook
    flags:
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
1k_Money:
    type: item
    debug: false
    material: paper
    flags:
        command: money give {player} -s 1000
    mechanisms:
        quantity: 1
    display name: <&6>☧ 1,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>5 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
2k_Money:
    type: item
    debug: false
    material: paper
    flags:
        command: money give {player} -s 2000
    mechanisms:
        quantity: 2
    display name: <&6>☧ 2,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>8 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
5k_Money:
    type: item
    debug: false
    material: paper
    flags:
        command: money give {player} -s 5000
    mechanisms:
        quantity: 5
    display name: <&6>☧ 5,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>15 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
10k_Money:
    type: item
    debug: false
    material: paper
    flags:
        command: money give {player} -s 10000
    mechanisms:
        quantity: 10
    display name: <&6>☧ 10,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>20 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
25k_Money:
    type: item
    debug: false
    material: paper
    flags:
        command: money give {player} -s 25000
    mechanisms:
        quantity: 25
    display name: <&6>☧ 25,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>45 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
50k_Money:
    type: item
    debug: false
    material: paper
    flags:
        command: money give {player} -s 50000
    mechanisms:
        quantity: 50
    display name: <&6>☧ 50,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>80 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
100k_Money:
    type: item
    debug: false
    material: gold_nugget
    flags:
        command: money give {player} -s 100000
    display name: <&6>☧ 100,000 money
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>140 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
5m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        command: flightcharge add {player} 300
    mechanisms:
        quantity: 5
    display name: <&color[#87CEEB]>5 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>10 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
10m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        command: flightcharge add {player} 600
    mechanisms:
        quantity: 10
    display name: <&color[#87CEEB]>10 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>19 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
20m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        command: flightcharge add {player} 1200
    mechanisms:
        quantity: 20
    display name: <&color[#87CEEB]>20 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>36 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
30m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        command: flightcharge add {player} 1800
    mechanisms:
        quantity: 30
    display name: <&color[#87CEEB]>30 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>51 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
45m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        command: flightcharge add {player} 2700
    mechanisms:
        quantity: 45
    display name: <&color[#87CEEB]>45 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>72 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!
60m_Fly:
    type: item
    debug: false
    material: feather
    flags:
        command: flightcharge add {player} 3600
    mechanisms:
        quantity: 60
    display name: <&color[#87CEEB]>60 Minutes fly
    lore:
    - <empty>
    - <&color[#0de2e8]><&l>Cost: <&color[#0de8ae]>90 <&color[#0de2e8]>Vote Points
    - <&color[#32cd32]>Unlimited purchases available!