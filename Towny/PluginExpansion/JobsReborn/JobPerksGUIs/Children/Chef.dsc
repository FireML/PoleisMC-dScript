Chef_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#b09f71]><&l>Chef Perks
    slots:
    - [Chef_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Chef_GUI_Recipe] [blue_stained_glass_pane] [Chef_GUI_Perk1] [blue_stained_glass_pane] [Chef_GUI_Perk2] [blue_stained_glass_pane] [Chef_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Explorer_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#b09f71]>Job Perk Information
    lore:
    -    <&f><&n>Level ## Detail
    - <&b>╾⊰ Description of what
    - <&b>╾⊰ the perk does
    - <empty>
    - <&b>╾⊰ Any restrictions if
    - <&b>╾⊰ applicable
    - <empty>
    - <&b>╾⊰ How to use the perk
    - <&b>╾⊰ if applicable
    - <empty>

Chef_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Chef_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Chef_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#b09f71]>Chef Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Hunger Apple
    - <&b>╾⊰ An apple unique in nature that
    - <&b>╾⊰ will make you hungry
    - <&b>╾⊰ so you can eat more food
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe apple
    - <empty>
    flags:
      permission: poleis.jobperk.chef.0
    mechanisms:
      hides:
      - enchants

Chef_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#b09f71]>Chef Level 50
    lore:
    -    <&f><&n>Level 50 Perk: {name}
    - <&b>╾⊰ Description of what the
    - <&b>╾⊰ perk is and/or what
    - <&b>╾⊰ it does for the player
    - <empty>
    - <&b>╾⊰ Valid<&co>
    - <&b>╾⊰ List the valid
    - <&b>╾⊰ things in these lines not to
    - <&b>╾⊰ exceed the prior line
    - <empty>
    - <&b>╾⊰ action needed for the command
    - <&b>╾⊰ Use with: /command
    - <empty>
    flags:
      permission: poleis.jobperk.chef.1
    mechanisms:
      hides:
      - enchants

Chef_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#b09f71]>Chef Level 75
    lore:
    -    <&f><&n>Level 75 Perk: 25 Smokers
    - <&b>╾⊰ Ability to register
    - <&b>╾⊰ up to 25 smokers
    - <empty>
    flags:
      permission: jobs.maxsmokers.25
    mechanisms:
      hides:
      - enchants

Chef_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#b09f71]>Chef Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Autocooking
    - <&b>╾⊰ Cooks all food in your
    - <&b>╾⊰ inventory when you run
    - <&b>╾⊰ the command
    - <empty>
    - <&b>╾⊰ Valid items<&co>
    - <&b>╾⊰ food items that can be cooked
    - <empty>
    - <&b>╾⊰ Use with: /cook
    - <empty>
    flags:
      permission: poleis.jobperk.chef.3
    mechanisms:
      hides:
      - enchants
