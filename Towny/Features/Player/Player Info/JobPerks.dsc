JobPerks_Command:
  type: command
  name: jobperks
  description: Shows you all Job Perks
  usage: /jobperks
  script:
  - stop if:<context.source_type.equals[player].not>
  - inventory open destination:JobPerks_GUI

JobPerks_GUI:
    type: inventory
    inventory: chest
    gui: true
    title: <&color[#000fff]><&l>Job Perks: /jobs perks
    slots:
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [JobPerks_GUI_AgesanderGuest] [JobPerks_GUI_Archaeologist] [JobPerks_GUI_Aristos] [JobPerks_GUI_Blacksmith] [JobPerks_GUI_Carpenter] [JobPerks_GUI_Chef] [JobPerks_GUI_Chemist] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [JobPerks_GUI_Explorer] [JobPerks_GUI_Farmer] [JobPerks_GUI_Miner] [JobPerks_GUI_Seafarer] [JobPerks_GUI_Tekton] [JobPerks_GUI_VoidKhaos] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_Exit] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

JobPerks_GUI_Handler:
    type: world
    events:
        # Glowy Handler
        on player opens JobPerks_GUI:
        - repeat 45:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission1].not>
            - repeat next if:<[slot].has_flag[permission2].not>
            - repeat next if:<[slot].has_flag[permission3].not>
            - repeat next if:<[slot].has_flag[permission4].not>
            - define 1 <[slot].flag[permission1]>
            - define 2 <[slot].flag[permission2]>
            - define 3 <[slot].flag[permission3]>
            - define 4 <[slot].flag[permission4]>
            - if <player.has_permission[<[1]>]> && <player.has_permission[<[2]>]> && <player.has_permission[<[3]>]> && <player.has_permission[<[4]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>
        on player clicks item in JobPerks_GUI:
        - stop if:<context.item.has_flag[open].not>
        - if <context.item.flag[open]> == exit:
            - execute as_player jobsmenu
        - else:
            - inventory open destination:<context.item.flag[open]>_GUI

JobPerks_GUI_Exit:
  type: item
  material: structure_void
  display name: <&color[#77DD77]>Exit
  flags:
    open: exit

JobPerks_GUI_AgesanderGuest:
    type: item
    material: Glowstone
    display name: <&color[#f0551a]><&l>Agesander Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open AgesanderGuest Perks
    - <empty>
    flags:
      open: agesanderguestperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Archaeologist:
    type: item
    material: Diamond_Shovel
    display name: <&color[#b56e28]><&l>Archaeologist Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Archaeologist perks
    - <empty>
    flags:
      open: archaeologistperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Aristos:
    type: item
    material: Beehive
    display name: <&color[#eba937]><&l>Aristos Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Aristos perks
    - <empty>
    flags:
      open: aristosperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Blacksmith:
    type: item
    material: Furnace
    display name: <&color[#c4a602]><&l>Blacksmith Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Blacksmith perks
    - <empty>
    flags:
      open: blacksmithperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants
  
JobPerks_GUI_Carpenter:
    type: item
    material: Brick_Stairs
    display name: <&color[#9c17a6]><&l>Carpenter Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Carpenter perks
    - <empty>
    flags:
      open: carpenterperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Chef:
    type: item
    material: Cooked_Beef
    display name: <&color[#b09f71]><&l>Chef Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Chef perks
    - <empty>
    flags:
      open: chefperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Chemist:
    type: item
    material: Brewing_Stand
    display name: <&color[#de5273]><&l>Chemist Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Chemist perks
    - <empty>
    flags:
      open: chemistperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Explorer:
    type: item
    material: Leather_Boots
    display name: <&color[#1e8005]><&l>Explorer Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Explorer perks
    - <empty>
    flags:
      open: explorerperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Farmer:
    type: item
    material: Composter
    display name: <&color[#07ab80]><&l>Farmer Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Farmer perks
    - <empty>
    flags:
      open: farmerperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Miner:
    type: item
    material: Diamond_Pickaxe
    display name: <&color[#858177]><&l>Miner Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Miner perks
    - <empty>
    flags:
      open: minerperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Seafarer:
    type: item
    material: Fishing_Rod
    display name: <&color[#0202ab]><&l>Seafarer Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Seafarer perks
    - <empty>
    flags:
      open: seafarerperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Tekton:
    type: item
    material: Birch_Log
    display name: <&color[#69522c]><&l>Tekton Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open Tekton perks
    - <empty>
    flags:
      open: tektonperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_VoidKhaos:
    type: item
    material: Dragon_Breath
    display name: <&color[#72017a]><&l>VoidKhaos Perks
    lore:
    -      <&b>╾⊰  Recipe: unlocks at level 25
    -      <&b>╾⊰  Perk 1: unlocks at level 50
    -      <&b>╾⊰  Perk 2: unlocks at level 75
    -      <&b>╾⊰  Perk 3: unlocks at level 100
    - <empty>
    - <&f>╾⊰ Click to open VoidKhaos perks
    - <empty>
    flags:
      open: voidkhaosperks
      permission1: permission.1.example
      permission2: permission.2.example
      permission3: permission.3.example
      permission4: permission.4.example
    mechanisms:
      hides:
      - enchants