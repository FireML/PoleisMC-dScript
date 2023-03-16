JobPerks_Command:
  type: command
  debug: false
  name: jobperks
  description: Shows you all Job Perks
  usage: /jobperks
  script:
  - stop if:<context.source_type.equals[player].not>
  - inventory open destination:JobPerks_GUI

JobPerks_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#000fff]><&l>Job Perks: /jobs perks
    slots:
    - [JobPerks_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [JobPerks_GUI_Agesander] [JobPerks_GUI_Archaeologist] [JobPerks_GUI_Aristos] [JobPerks_GUI_Blacksmith] [JobPerks_GUI_Carpenter] [JobPerks_GUI_Chef] [JobPerks_GUI_Chemist] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [JobPerks_GUI_Explorer] [JobPerks_GUI_Farmer] [JobPerks_GUI_Miner] [JobPerks_GUI_Seafarer] [JobPerks_GUI_Tekton] [JobPerks_GUI_VoidKhaos] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_Exit] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

JobPerks_GUI_Handler:
    type: world
    debug: false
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
        on player clicks JobPerks_GUI_ExitTo in inventory:
        - inventory open destination:JobPerks_GUI

JobPerks_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#000fff]>Information
    lore:
    - <empty>
    -    <&f><&n>If the job icon glows
    - <&b>╾⊰ You have unlocked all the perks
    - <&b>╾⊰ within the job the block is for.
    - <empty>
    -    <&f><&n>If the perk icon glows
    - <&b>╾⊰ You have unlocked the perk
    - <&b>╾⊰ for the icon shown
    - <empty>
    - <&f>╾⊰ Click to open job specific perks

JobPerks_GUI_Exit:
    type: item
    debug: false
    material: structure_void
    display name: <&color[#77DD77]>Exit
    flags:
      open: exit

## To be used in Child GUIs
JobPerks_GUI_ExitTo:
    type: item
    debug: false
    material: structure_void
    display name: <&color[#77DD77]>Return to Job Perks

JobPerks_GUI_Agesander:
    type: item
    debug: false
    material: Glowstone
    display name: <&color[#f0551a]><&l>Agesander Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Agesander Perks
    - <empty>
    flags:
      open: Agesander
      permission1: poleis.jobperk.Agesander.0
      permission2: poleis.jobperk.Agesander.1
      permission3: poleis.jobperk.Agesander.2
      permission4: poleis.jobperk.Agesander.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Archaeologist:
    type: item
    debug: false
    material: Diamond_Shovel
    display name: <&color[#b56e28]><&l>Archaeologist Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Archaeologist perks
    - <empty>
    flags:
      open: archaeologist
      permission1: poleis.jobperk.Archaeologist.0
      permission2: poleis.jobperk.Archaeologist.1
      permission3: poleis.jobperk.Archaeologist.2
      permission4: poleis.jobperk.Archaeologist.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Aristos:
    type: item
    debug: false
    material: Beehive
    display name: <&color[#eba937]><&l>Aristos Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Aristos perks
    - <empty>
    flags:
      open: aristos
      permission1: poleis.jobperk.Aristos.0
      permission2: poleis.jobperk.Aristos.1
      permission3: poleis.jobperk.Aristos.2
      permission4: poleis.jobperk.Aristos.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Blacksmith:
    type: item
    debug: false
    material: Furnace
    display name: <&color[#c4a602]><&l>Blacksmith Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Blacksmith perks
    - <empty>
    flags:
      open: blacksmith
      permission1: poleis.jobperk.blacksmith.0
      permission2: poleis.jobperk.blacksmith.1
      permission3: poleis.jobperk.blacksmith.2
      permission4: poleis.jobperk.blacksmith.3
    mechanisms:
      hides:
      - enchants
  
JobPerks_GUI_Carpenter:
    type: item
    debug: false
    material: Brick_Stairs
    display name: <&color[#9c17a6]><&l>Carpenter Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Carpenter perks
    - <empty>
    flags:
      open: carpenter
      permission1: poleis.jobperk.Carpenter.0
      permission2: poleis.jobperk.Carpenter.1
      permission3: poleis.jobperk.Carpenter.2
      permission4: poleis.jobperk.Carpenter.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Chef:
    type: item
    debug: false
    material: Cooked_Beef
    display name: <&color[#b09f71]><&l>Chef Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Chef perks
    - <empty>
    flags:
      open: chef
      permission1: poleis.jobperk.chef.0
      permission2: poleis.jobperk.chef.1
      permission3: poleis.jobperk.chef.2
      permission4: poleis.jobperk.chef.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Chemist:
    type: item
    debug: false
    material: Brewing_Stand
    display name: <&color[#de5273]><&l>Chemist Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Chemist perks
    - <empty>
    flags:
      open: chemist
      permission1: poleis.jobperk.Chemist.0
      permission2: poleis.jobperk.Chemist.1
      permission3: poleis.jobperk.Chemist.2
      permission4: poleis.jobperk.Chemist.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Explorer:
    type: item
    debug: false
    material: Leather_Boots
    display name: <&color[#1e8005]><&l>Explorer Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Explorer perks
    - <empty>
    flags:
      open: explorer
      permission1: poleis.jobperk.Explorer.0
      permission2: poleis.jobperk.Explorer.1
      permission3: poleis.jobperk.Explorer.2
      permission4: poleis.jobperk.Explorer.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Farmer:
    type: item
    debug: false
    material: Composter
    display name: <&color[#07ab80]><&l>Farmer Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Farmer perks
    - <empty>
    flags:
      open: farmer
      permission1: poleis.jobperk.farmer.0
      permission2: poleis.jobperk.farmer.1
      permission3: poleis.jobperk.farmer.2
      permission4: poleis.jobperk.farmer.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Miner:
    type: item
    debug: false
    material: Diamond_Pickaxe
    display name: <&color[#858177]><&l>Miner Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Miner perks
    - <empty>
    flags:
      open: miner
      permission1: poleis.jobperk.miner.0
      permission2: poleis.jobperk.miner.1
      permission3: poleis.jobperk.miner.2
      permission4: poleis.jobperk.miner.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Seafarer:
    type: item
    debug: false
    material: Fishing_Rod
    display name: <&color[#0cfafa]><&l>Seafarer Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Seafarer perks
    - <empty>
    flags:
      open: seafarer
      permission1: poleis.jobperk.Seafarer.0
      permission2: poleis.jobperk.Seafarer.1
      permission3: cmi.command.weather.rain
      permission4: poleis.jobperk.Seafarer.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_Tekton:
    type: item
    debug: false
    material: Birch_Log
    display name: <&color[#69522c]><&l>Tekton Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open Tekton perks
    - <empty>
    flags:
      open: tekton
      permission1: poleis.jobperk.Tekton.0
      permission2: poleis.jobperk.Tekton.1
      permission3: cmi.command.jump
      permission4: poleis.jobperk.Tekton.3
    mechanisms:
      hides:
      - enchants

JobPerks_GUI_VoidKhaos:
    type: item
    debug: false
    material: Dragon_Breath
    display name: <&color[#72017a]><&l>VoidKhaos Perks
    lore:
    -      <&b>╾⊰  Recipe: Unlocks at Level 25
    -      <&b>╾⊰  Perk 1: Unlocks at Level 50
    -      <&b>╾⊰  Perk 2: Unlocks at Level 75
    -      <&b>╾⊰  Perk 3: Unlocks at Level 100
    - <empty>
    - <&f>╾⊰ Click to open VoidKhaos perks
    - <empty>
    flags:
      open: voidkhaos
      permission1: poleis.jobperk.VoidKhaos.0
      permission2: poleis.jobperk.VoidKhaos.0
      permission3: poleis.jobperk.VoidKhaos.0
      permission4: poleis.jobperk.VoidKhaos.0
    mechanisms:
      hides:
      - enchants
